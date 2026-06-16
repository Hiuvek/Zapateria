<?php
$user = current_user();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $password = post_required_text('password', 'Nueva contrasena', 255);
        $confirm = post_required_text('password_confirm', 'Confirmacion de contrasena', 255);

        if ($password === '' || strlen($password) < 6) {
            throw new RuntimeException('La contrasena debe tener al menos 6 caracteres.');
        }
        if ($password !== $confirm) {
            throw new RuntimeException('Las contrasenas no coinciden.');
        }

        execute_sql(
            "UPDATE empleados SET contrasena_hash = ? WHERE id_empleado = ?",
            [password_hash($password, PASSWORD_DEFAULT), (int)$user['id_empleado']]
        );
        flash('Contrasena actualizada.');
    } catch (Throwable $e) {
        flash('No se pudo actualizar el perfil: ' . $e->getMessage(), 'error');
    }

    redirect_to('perfil');
}

$fresh = fetch_one(
    "SELECT e.id_empleado, e.nombre, e.apellido, e.puesto, e.usuario, e.estado, e.fecha_registro,
            r.nombre_rol
     FROM empleados e
     JOIN roles r ON e.id_rol = r.id_rol
     WHERE e.id_empleado = ?",
    [(int)$user['id_empleado']]
);

$profileName = person_role_name($fresh['nombre'] ?? '', $fresh['apellido'] ?? '', $fresh['nombre_rol'] ?? '');
?>

<section class="panel profile-panel">
    <div class="profile-hero">
        <span class="profile-avatar"><?= icon('perfil', 'profile-avatar-icon') ?></span>
        <div class="profile-identity">
            <p class="eyebrow">Mi perfil</p>
            <h2><?= h($profileName) ?></h2>
            <p><?= h($fresh['puesto'] ?? '-') ?> · <?= h($fresh['usuario'] ?? '-') ?></p>
        </div>
        <div class="profile-status">
            <?= ($fresh['estado'] ?? '') === 'activo' ? badge('Activo', 'ok') : badge('Inactivo', 'danger') ?>
        </div>
    </div>

    <div class="grid grid-4 profile-grid">
        <div class="metric profile-metric">
            <span>Usuario</span>
            <strong><?= h($fresh['usuario'] ?? '-') ?></strong>
        </div>
        <div class="metric profile-metric">
            <span>Puesto</span>
            <strong><?= h($fresh['puesto'] ?? '-') ?></strong>
        </div>
        <div class="metric profile-metric">
            <span>Rol</span>
            <strong><?= h($fresh['nombre_rol'] ?? '-') ?></strong>
        </div>
        <div class="metric profile-metric">
            <span>Registro</span>
            <strong><?= h(date_short($fresh['fecha_registro'] ?? null)) ?></strong>
        </div>
    </div>
</section>

<section class="panel profile-security-panel">
    <div class="panel-header">
        <div>
            <p class="eyebrow">Seguridad</p>
            <h2><?= icon('lock', 'title-icon') ?> Cambiar contrasena</h2>
        </div>
    </div>
    <form method="post" class="form-grid profile-password-form">
        <?= csrf_field() ?>
        <label>Nueva contrasena
            <input name="password" type="password" minlength="6" maxlength="255" required>
        </label>
        <label>Confirmar contrasena
            <input name="password_confirm" type="password" minlength="6" maxlength="255" required>
        </label>
        <button class="btn btn-primary" type="submit"><?= icon('save') ?> Actualizar</button>
    </form>
</section>
