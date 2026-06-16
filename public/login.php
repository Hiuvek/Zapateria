<?php
require __DIR__ . '/../app/db.php';
require __DIR__ . '/../app/helpers.php';
require __DIR__ . '/../app/auth.php';

if (current_user()) {
    header('Location: index.php');
    exit;
}

$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_csrf();
    $usuario = post_string('usuario');
    $password = post_string('password');

    if ($usuario === '' || $password === '' || text_length($usuario) > 100 || text_length($password) > 255) {
        $error = 'Usuario o contraseña incorrectos.';
    } else try {
        if (attempt_login($usuario, $password)) {
            header('Location: index.php');
            exit;
        }
        $error = 'Usuario o contraseña incorrectos.';
    } catch (Throwable $e) {
        $error = 'No se pudo conectar con la base de datos. Revisa config/config.php e importa el SQL.';
    }
}
?>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Iniciar sesión | Zapatería</title>
    <link rel="stylesheet" href="assets/styles.css?v=<?= filemtime(__DIR__ . '/assets/styles.css') ?>">
</head>
<body class="login-body">
    <main class="login-shell">
        <section class="login-panel">
            <p class="eyebrow">Sistema de zapatería</p>
            <h1 class="page-title"><?= icon('login', 'title-icon') ?> Iniciar sesión</h1>
            <?php if ($error): ?>
                <div class="alert alert-error"><?= h($error) ?></div>
            <?php endif; ?>
            <form method="post" class="form-stack">
                <?= csrf_field() ?>
                <label>
                    <span class="label-text"><?= icon('user') ?> Usuario</span>
                    <input name="usuario" maxlength="100" autocomplete="username" required autofocus>
                </label>
                <label>
                    <span class="label-text"><?= icon('lock') ?> Contraseña</span>
                    <input name="password" type="password" maxlength="255" autocomplete="current-password" required>
                </label>
                <button class="btn btn-primary" type="submit"><?= icon('login') ?> Entrar</button>
            </form>
            <div class="test-users-box">
                <strong><?= icon('clientes') ?> Usuarios de prueba</strong>
                <span><b>admin</b> / 123456 - Kevin Manuel Gomez Nava (Administrador)</span>
                <span><b>vendedor</b> / 123456 - Jonathan Isaac Salazar Rivera (Vendedor)</span>
                <span><b>vendedor_kevin</b> / 123456 - Kevin Manuel Gomez Nava (Vendedor)</span>
                <span><b>almacenista</b> / 123456 - Kevin Manuel Gomez Nava (Almacenista)</span>
                <span><b>gerente</b> / 123456 - Jonathan Isaac Salazar Rivera (Gerente)</span>
            </div>
        </section>
    </main>
</body>
</html>
