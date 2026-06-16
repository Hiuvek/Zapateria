<?php

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

function current_user(): ?array
{
    static $refreshed = false;

    if (empty($_SESSION['user'])) {
        return null;
    }

    if (!$refreshed && !empty($_SESSION['user']['id_empleado'])) {
        $fresh = fetch_one(
            "SELECT e.id_empleado, e.nombre, e.apellido, e.puesto, e.usuario,
                    e.estado, r.id_rol, r.nombre_rol
             FROM empleados e
             JOIN roles r ON e.id_rol = r.id_rol
             WHERE e.id_empleado = ? AND e.estado = 'activo'
             LIMIT 1",
            [(int)$_SESSION['user']['id_empleado']]
        );

        if ($fresh) {
            $_SESSION['user'] = $fresh;
        }
        $refreshed = true;
    }

    return $_SESSION['user'] ?? null;
}

function require_login(): void
{
    if (!current_user()) {
        header('Location: login.php');
        exit;
    }
}

function logout(): void
{
    $_SESSION = [];
    if (ini_get('session.use_cookies')) {
        $params = session_get_cookie_params();
        setcookie(session_name(), '', time() - 42000, $params['path'], $params['domain'], $params['secure'], $params['httponly']);
    }
    session_destroy();
}

function role_name(?array $user = null): string
{
    $user = $user ?: current_user();
    return strtolower(trim((string)($user['nombre_rol'] ?? '')));
}

function is_admin(): bool
{
    return role_name() === 'administrador';
}

function is_vendedor(): bool
{
    return role_name() === 'vendedor';
}

function is_almacenista(): bool
{
    return role_name() === 'almacenista';
}

function is_gerente(): bool
{
    return role_name() === 'gerente' || role_name() === 'supervisor';
}

function attempt_login(string $usuario, string $password): bool
{
    $user = fetch_one(
        "SELECT e.id_empleado, e.nombre, e.apellido, e.puesto, e.usuario,
                e.contrasena_hash, e.estado, r.id_rol, r.nombre_rol
         FROM empleados e
         JOIN roles r ON e.id_rol = r.id_rol
         WHERE e.usuario = ? AND e.estado = 'activo'
         LIMIT 1",
        [$usuario]
    );

    if (!$user || !password_verify($password, (string)$user['contrasena_hash'])) {
        return false;
    }

    unset($user['contrasena_hash']);
    $_SESSION['user'] = $user;
    session_regenerate_id(true);
    return true;
}

function can_access(string $page): bool
{
    if (is_admin()) {
        return true;
    }

    $common = ['dashboard', 'inventario', 'productos', 'perfil'];
    if (in_array($page, $common, true)) {
        return true;
    }

    if (is_vendedor()) {
        return in_array($page, ['ventas', 'clientes', 'compras'], true);
    }

    if (is_almacenista()) {
        return in_array($page, ['compras', 'proveedores', 'catalogos'], true);
    }

    if (is_gerente()) {
        return in_array($page, ['reportes'], true);
    }

    return false;
}

function nav_items(): array
{
    $items = [
        ['Dashboard', 'dashboard'],
        ['Inventario', 'inventario'],
        ['Catálogo', 'productos'],
        ['Mi perfil', 'perfil'],
    ];

    if (is_admin() || is_vendedor()) {
        $items[] = ['Ventas', 'ventas'];
        $items[] = ['Clientes', 'clientes'];
    }

    if (is_admin() || is_almacenista() || is_vendedor()) {
        $items[] = ['Compras', 'compras'];
    }

    if (is_admin() || is_almacenista()) {
        $items[] = ['Proveedores', 'proveedores'];
    }

    if (is_admin() || is_gerente()) {
        $items[] = ['Reportes', 'reportes'];
    }

    if (is_admin()) {
        $items[] = ['Empleados', 'empleados'];
    }

    if (is_admin() || is_almacenista()) {
        $items[] = ['Catálogos', 'catalogos'];
    }

    if (is_admin()) {
        $items[] = ['Auditoría', 'auditoria'];
    }

    return $items;
}
