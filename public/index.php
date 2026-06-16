<?php
ob_start();

require __DIR__ . '/../app/db.php';
require __DIR__ . '/../app/helpers.php';
require __DIR__ . '/../app/auth.php';

require_login();
verify_csrf();

$page = query_string('page', 'dashboard');
$allowedPages = [
    'dashboard', 'ventas', 'clientes', 'inventario', 'productos', 'compras',
    'proveedores', 'reportes', 'empleados', 'catalogos', 'auditoria', 'perfil',
];

if (!in_array($page, $allowedPages, true)) {
    $page = 'dashboard';
}

$file = __DIR__ . '/../app/pages/' . $page . '.php';
$user = current_user();
$flash = flash();
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Zapatería Proyecto</title>
    <link rel="stylesheet" href="assets/styles.css?v=<?= filemtime(__DIR__ . '/assets/styles.css') ?>">
    <script src="assets/app.js?v=<?= filemtime(__DIR__ . '/assets/app.js') ?>" defer></script>
</head>
<body>
    <aside class="sidebar">
        <div class="brand">
            <span class="brand-mark"><?= icon('productos', 'brand-icon') ?></span>
            <div>
                <strong>Zapatería</strong>
                <small><?= h($user['nombre_rol']) ?></small>
            </div>
        </div>
        <nav>
            <?php foreach (nav_items() as [$label, $target]): ?>
                <a class="<?= $page === $target ? 'active' : '' ?>" href="index.php?page=<?= h($target) ?>">
                    <?= icon($target, 'nav-icon') ?>
                    <span><?= h($label) ?></span>
                </a>
            <?php endforeach; ?>
        </nav>
    </aside>

    <main class="main">
        <header class="topbar">
            <div class="topbar-title">
                <p class="eyebrow"><?= h($user['puesto']) ?></p>
                <h1><?= h(person_role_name($user['nombre'] ?? '', $user['apellido'] ?? '', $user['nombre_rol'] ?? '')) ?></h1>
            </div>
            <a class="btn btn-light topbar-action" href="logout.php"><?= icon('logout') ?> Salir</a>
        </header>

        <?php if ($flash): ?>
            <div class="alert alert-<?= h($flash['type']) ?>"><?= h($flash['message']) ?></div>
        <?php endif; ?>

        <?php
        if (!can_access($page)) {
            include __DIR__ . '/../app/pages/403.php';
        } elseif (is_file($file)) {
            include $file;
        } else {
            include __DIR__ . '/../app/pages/dashboard.php';
        }
        ?>
    </main>
</body>
</html>
