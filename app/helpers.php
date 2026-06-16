<?php

function h(?string $value): string
{
    return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
}

function money($value): string
{
    return '$' . number_format((float)$value, 2);
}

function date_short(?string $value): string
{
    if (!$value) {
        return '-';
    }
    return date('d/m/Y H:i', strtotime($value));
}

function person_role_name(?string $name, ?string $lastName, ?string $role): string
{
    $fullName = trim((string)$name . ' ' . (string)$lastName);
    $roleText = trim((string)$role);

    if ($fullName === '') {
        return $roleText !== '' ? '(' . $roleText . ')' : '-';
    }

    return $roleText !== '' ? $fullName . ' (' . $roleText . ')' : $fullName;
}

function redirect_to(string $page, array $params = [])
{
    $query = http_build_query(array_merge(['page' => $page], $params));
    $location = 'index.php?' . $query;

    if (!headers_sent()) {
        while (ob_get_level() > 0) {
            ob_end_clean();
        }
        header('Location: ' . $location);
        exit;
    }

    echo '<script>window.location.href=' . json_encode($location) . ';</script>';
    echo '<noscript><a href="' . h($location) . '">Continuar</a></noscript>';
    exit;
}

function flash(?string $message = null, string $type = 'ok'): ?array
{
    if ($message !== null) {
        $_SESSION['flash'] = ['message' => $message, 'type' => $type];
        return null;
    }

    $current = $_SESSION['flash'] ?? null;
    unset($_SESSION['flash']);
    return $current;
}

function csrf_token(): string
{
    if (empty($_SESSION['csrf'])) {
        $_SESSION['csrf'] = bin2hex(random_bytes(24));
    }
    return $_SESSION['csrf'];
}

function csrf_field(): string
{
    return '<input type="hidden" name="csrf" value="' . h(csrf_token()) . '">';
}

function verify_csrf(): void
{
    if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
        return;
    }

    if (!hash_equals($_SESSION['csrf'] ?? '', $_POST['csrf'] ?? '')) {
        http_response_code(419);
        exit('Sesion expirada. Vuelve a intentarlo.');
    }
}

function post_string(string $key, string $default = ''): string
{
    return trim((string)($_POST[$key] ?? $default));
}

function post_int(string $key, ?int $default = null): ?int
{
    $value = $_POST[$key] ?? null;
    if ($value === null || $value === '') {
        return $default;
    }
    return (int)$value;
}

function text_length(string $value): int
{
    return function_exists('mb_strlen') ? mb_strlen($value, 'UTF-8') : strlen($value);
}

function validated_text($value, string $label, int $maxLength, bool $required = true): string
{
    if (!is_scalar($value) && $value !== null) {
        throw new RuntimeException($label . ' no es válido.');
    }

    $text = trim((string)$value);
    if ($required && $text === '') {
        throw new RuntimeException($label . ' es obligatorio.');
    }
    if (text_length($text) > $maxLength) {
        throw new RuntimeException($label . ' no puede superar ' . $maxLength . ' caracteres.');
    }
    return $text;
}

function post_required_text(string $key, string $label, int $maxLength): string
{
    return validated_text($_POST[$key] ?? null, $label, $maxLength, true);
}

function post_optional_text(string $key, string $label, int $maxLength): string
{
    return validated_text($_POST[$key] ?? null, $label, $maxLength, false);
}

function validated_int($value, string $label, int $min = 1, ?int $max = null): int
{
    if (is_array($value) || is_object($value) || $value === null || $value === '') {
        throw new RuntimeException($label . ' es obligatorio.');
    }

    $validated = filter_var($value, FILTER_VALIDATE_INT);
    if ($validated === false || $validated < $min || ($max !== null && $validated > $max)) {
        $range = $max === null ? 'mayor o igual a ' . $min : 'entre ' . $min . ' y ' . $max;
        throw new RuntimeException($label . ' debe ser un número entero ' . $range . '.');
    }
    return (int)$validated;
}

function post_required_int(string $key, string $label, int $min = 1, ?int $max = null): int
{
    return validated_int($_POST[$key] ?? null, $label, $min, $max);
}

function post_optional_int(string $key, string $label, int $min = 1, ?int $max = null): ?int
{
    $value = $_POST[$key] ?? null;
    if ($value === null || $value === '') {
        return null;
    }
    return validated_int($value, $label, $min, $max);
}

function validated_decimal($value, string $label, float $min = 0, ?float $max = null): float
{
    if (is_array($value) || is_object($value) || $value === null || trim((string)$value) === '' || !is_numeric($value)) {
        throw new RuntimeException($label . ' debe ser un número válido.');
    }

    $number = (float)$value;
    if (!is_finite($number) || $number < $min || ($max !== null && $number > $max)) {
        $range = $max === null ? 'mayor o igual a ' . $min : 'entre ' . $min . ' y ' . $max;
        throw new RuntimeException($label . ' debe ser ' . $range . '.');
    }
    return round($number, 2);
}

function post_required_decimal(string $key, string $label, float $min = 0, ?float $max = null): float
{
    return validated_decimal($_POST[$key] ?? null, $label, $min, $max);
}

function validated_email($value, string $label = 'Correo'): string
{
    $email = validated_text($value, $label, 100, false);
    if ($email !== '' && !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        throw new RuntimeException($label . ' no tiene un formato válido.');
    }
    return $email;
}

function validated_phone($value, string $label = 'Teléfono'): string
{
    $phone = validated_text($value, $label, 20, false);
    if ($phone !== '' && !preg_match('/^[0-9+().\s-]{7,20}$/', $phone)) {
        throw new RuntimeException($label . ' contiene caracteres no válidos.');
    }
    return $phone;
}

function assert_choice(string $value, array $allowed, string $label): string
{
    if (!in_array($value, $allowed, true)) {
        throw new RuntimeException($label . ' no es válido.');
    }
    return $value;
}

function assert_record_exists(string $table, string $idColumn, int $id, string $label): void
{
    if (!preg_match('/^[a-z_]+$/', $table) || !preg_match('/^[a-z_]+$/', $idColumn)) {
        throw new RuntimeException('Validación interna no válida.');
    }
    if (!fetch_one("SELECT $idColumn FROM $table WHERE $idColumn = ? LIMIT 1", [$id])) {
        throw new RuntimeException($label . ' no existe.');
    }
}

function parse_item_reference($value, string $label = 'Producto y talla'): array
{
    if (!is_string($value) || !preg_match('/^([1-9][0-9]*)\|([1-9][0-9]*)$/', $value, $matches)) {
        throw new RuntimeException($label . ' no es válido.');
    }
    return [(int)$matches[1], (int)$matches[2]];
}

function query_date(string $key): string
{
    $value = query_string($key);
    if ($value === '') {
        return '';
    }

    $date = DateTime::createFromFormat('!Y-m-d', $value);
    return $date && $date->format('Y-m-d') === $value ? $value : '';
}

function validate_date_range(string $from, string $to): void
{
    if ($from !== '' && $to !== '' && $from > $to) {
        throw new RuntimeException('La fecha inicial no puede ser posterior a la fecha final.');
    }
}

function query_string(string $key, string $default = ''): string
{
    return trim((string)($_GET[$key] ?? $default));
}

function selected($left, $right): string
{
    return (string)$left === (string)$right ? ' selected' : '';
}

function checked(bool $condition): string
{
    return $condition ? ' checked' : '';
}

function empty_state(string $text): void
{
    echo '<div class="empty">' . h($text) . '</div>';
}

function badge(?string $text, string $tone = 'neutral'): string
{
    return '<span class="badge badge-' . h($tone) . '">' . h($text ?: '-') . '</span>';
}

function product_image(?string $path, string $alt = 'Producto'): string
{
    if (!$path) {
        return '<span class="product-thumb product-thumb-empty">Sin imagen</span>';
    }

    return '<img class="product-thumb" src="' . h($path) . '" alt="' . h($alt) . '" loading="lazy">';
}

function icon(string $name, string $class = 'icon'): string
{
    $icons = [
        'dashboard' => '<path d="M4 13h6V4H4v9Z"/><path d="M14 20h6V4h-6v16Z"/><path d="M4 20h6v-3H4v3Z"/>',
        'inventario' => '<path d="M3 7.5 12 3l9 4.5-9 4.5-9-4.5Z"/><path d="M3 12l9 4.5 9-4.5"/><path d="M3 16.5 12 21l9-4.5"/>',
        'productos' => '<path d="M4 15c2.5 1.8 5.4 2.6 9.2 2.6H19c1.2 0 2-.8 2-1.8 0-.9-.6-1.6-1.5-1.8l-4.3-1c-1.3-.3-2.5-.9-3.4-1.8L9 8.5 7.5 10 9 12H6.8c-1.2 0-2.2.7-2.8 1.8Z"/><path d="M4 15v2c0 1.1.9 2 2 2h13"/>',
        'perfil' => '<path d="M20 21a8 8 0 0 0-16 0"/><circle cx="12" cy="7" r="4"/>',
        'ventas' => '<path d="M6 2 3 6v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V6l-3-4H6Z"/><path d="M3 6h18"/><path d="M16 10a4 4 0 0 1-8 0"/>',
        'clientes' => '<path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.9"/><path d="M16 3.1a4 4 0 0 1 0 7.8"/>',
        'compras' => '<path d="M8 6h13l-1.5 8H9.2L8 6Z"/><path d="M8 6 7.4 3H3"/><circle cx="10" cy="20" r="1.5"/><circle cx="18" cy="20" r="1.5"/>',
        'proveedores' => '<path d="M3 7h11v10H3V7Z"/><path d="M14 10h4l3 3v4h-7v-7Z"/><circle cx="7" cy="19" r="2"/><circle cx="17" cy="19" r="2"/>',
        'reportes' => '<path d="M4 19V5"/><path d="M4 19h16"/><path d="M8 16v-5"/><path d="M12 16V8"/><path d="M16 16v-3"/>',
        'empleados' => '<path d="M14 19a6 6 0 0 0-12 0"/><circle cx="8" cy="8" r="4"/><path d="M22 19a5 5 0 0 0-7-4.6"/><path d="M17 4a4 4 0 0 1 0 8"/>',
        'catalogos' => '<path d="M4 4h7v7H4V4Z"/><path d="M13 4h7v7h-7V4Z"/><path d="M4 13h7v7H4v-7Z"/><path d="M13 13h7v7h-7v-7Z"/>',
        'auditoria' => '<path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10Z"/><path d="m9 12 2 2 4-5"/>',
        'logout' => '<path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><path d="M16 17l5-5-5-5"/><path d="M21 12H9"/>',
        'user' => '<path d="M20 21a8 8 0 0 0-16 0"/><circle cx="12" cy="7" r="4"/>',
        'lock' => '<rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/>',
        'login' => '<path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="M10 17l5-5-5-5"/><path d="M15 12H3"/>',
        'search' => '<circle cx="11" cy="11" r="7"/><path d="m21 21-4.3-4.3"/>',
        'filter' => '<path d="M4 6h16"/><path d="M7 12h10"/><path d="M10 18h4"/>',
        'clear' => '<path d="M18 6 6 18"/><path d="m6 6 12 12"/>',
        'save' => '<path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2Z"/><path d="M17 21v-8H7v8"/><path d="M7 3v5h8"/>',
        'edit' => '<path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4 12.5-12.5Z"/>',
        'plus' => '<path d="M12 5v14"/><path d="M5 12h14"/>',
        'view' => '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/>',
        'alert' => '<path d="M12 9v4"/><path d="M12 17h.01"/><path d="M10.3 3.9 2.5 18a2 2 0 0 0 1.7 3h15.6a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0Z"/>',
        'spark' => '<path d="M12 2v5"/><path d="M12 17v5"/><path d="M4.2 4.2 7.8 7.8"/><path d="m16.2 16.2 3.6 3.6"/><path d="M2 12h5"/><path d="M17 12h5"/><path d="m4.2 19.8 3.6-3.6"/><path d="m16.2 7.8 3.6-3.6"/>',
    ];

    $body = $icons[$name] ?? $icons['spark'];
    return '<svg class="' . h($class) . '" viewBox="0 0 24 24" aria-hidden="true" focusable="false">' . $body . '</svg>';
}
