<?php
if (!is_admin()) {
    include __DIR__ . '/403.php';
    return;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');

    try {
        if ($action === 'save') {
            $id = post_optional_int('id_empleado', 'Empleado');
            $name = post_required_text('nombre', 'Nombre', 100);
            $lastName = post_required_text('apellido', 'Apellido', 100);
            $position = post_required_text('puesto', 'Puesto', 100);
            $username = post_required_text('usuario', 'Usuario', 100);
            $roleId = post_required_int('id_rol', 'Rol');
            $password = post_optional_text('password', 'Contraseña', 255);

            if (!preg_match('/^[A-Za-z0-9._-]{3,100}$/', $username)) {
                throw new RuntimeException('El usuario debe tener entre 3 y 100 caracteres y usar solo letras, números, punto, guion o guion bajo.');
            }
            if ($password !== '' && strlen($password) < 6) {
                throw new RuntimeException('La contraseña debe tener al menos 6 caracteres.');
            }
            assert_record_exists('roles', 'id_rol', $roleId, 'Rol');

            if ($id) {
                assert_record_exists('empleados', 'id_empleado', $id, 'Empleado');
                $params = [
                    $name,
                    $lastName,
                    $position,
                    $username,
                    $roleId,
                    $id,
                ];
                execute_sql(
                    "UPDATE empleados SET nombre=?, apellido=?, puesto=?, usuario=?, id_rol=? WHERE id_empleado=?",
                    $params
                );
                if ($password !== '') {
                    execute_sql(
                        "UPDATE empleados SET contrasena_hash=? WHERE id_empleado=?",
                        [password_hash($password, PASSWORD_DEFAULT), $id]
                    );
                }
                flash('Empleado actualizado.');
            } else {
                if ($password === '') {
                    $password = '123456';
                }
                execute_sql(
                    "INSERT INTO empleados (nombre, apellido, puesto, usuario, contrasena_hash, id_rol, estado)
                    VALUES (?, ?, ?, ?, ?, ?, 'activo')",
                    [
                        $name,
                        $lastName,
                        $position,
                        $username,
                        password_hash($password, PASSWORD_DEFAULT),
                        $roleId,
                    ]
                );
                flash('Empleado registrado.');
            }
        }

        if ($action === 'status') {
            $id = post_required_int('id_empleado', 'Empleado');
            $status = assert_choice(post_required_text('estado', 'Estado', 10), ['activo', 'inactivo'], 'Estado');
            assert_record_exists('empleados', 'id_empleado', $id, 'Empleado');
            if ($id === (int)current_user()['id_empleado'] && $status === 'inactivo') {
                throw new RuntimeException('No puedes desactivar tu propio usuario.');
            }
            execute_sql("UPDATE empleados SET estado = ? WHERE id_empleado = ?", [$status, $id]);
            flash('Estado de empleado actualizado.');
        }
    } catch (Throwable $e) {
        flash('No se pudo completar la acción: ' . $e->getMessage(), 'error');
    }

    redirect_to('empleados');
}

$search = query_string('q');
$editId = (int)query_string('edit', '0');
$where = '';
$params = [];
if ($search !== '') {
    $where = "WHERE CONCAT(e.nombre,' ',e.apellido) LIKE ? OR e.usuario LIKE ? OR r.nombre_rol LIKE ?";
    $like = '%' . $search . '%';
    $params = [$like, $like, $like];
}

$employees = fetch_all(
    "SELECT e.id_empleado, e.nombre, e.apellido, e.puesto, e.usuario, e.estado, e.fecha_registro,
            r.nombre_rol
     FROM empleados e
     JOIN roles r ON e.id_rol = r.id_rol
     $where
     ORDER BY e.nombre, e.apellido",
    $params
);
$roles = fetch_all("SELECT id_rol, nombre_rol FROM roles ORDER BY id_rol");
$editEmployee = $editId ? fetch_one(
    "SELECT e.*, r.nombre_rol
     FROM empleados e
     JOIN roles r ON e.id_rol = r.id_rol
     WHERE e.id_empleado = ?",
    [$editId]
) : null;
$auditEmployee = $editId ? fetch_all(
    "SELECT campo_modificado, valor_anterior, valor_nuevo, usuario_modificacion, fecha_modificacion
     FROM auditoria_empleados
     WHERE id_empleado = ?
     ORDER BY fecha_modificacion DESC
     LIMIT 20",
    [$editId]
) : [];
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Administrador</p>
        <h2>Gestión de empleados</h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="empleados">
        <input name="q" value="<?= h($search) ?>" placeholder="Nombre, usuario o rol">
        <button class="btn btn-light" type="submit">Buscar</button>
        <a class="btn btn-light" href="index.php?page=empleados">Limpiar</a>
    </form>
</section>

<section class="panel">
    <div class="panel-header">
        <div>
            <p class="eyebrow"><?= $editEmployee ? 'Editar' : 'Nuevo' ?></p>
            <h2><?= $editEmployee ? h(person_role_name($editEmployee['nombre'] ?? '', $editEmployee['apellido'] ?? '', $editEmployee['nombre_rol'] ?? '')) : 'Registrar empleado' ?></h2>
        </div>
        <?php if ($editEmployee): ?>
            <a class="btn btn-light" href="index.php?page=empleados">Cancelar edición</a>
        <?php endif; ?>
    </div>
    <form method="post" class="form-grid">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="id_empleado" value="<?= h($editEmployee['id_empleado'] ?? '') ?>">
        <label>Nombre
            <input name="nombre" maxlength="100" required value="<?= h($editEmployee['nombre'] ?? '') ?>">
        </label>
        <label>Apellido
            <input name="apellido" maxlength="100" required value="<?= h($editEmployee['apellido'] ?? '') ?>">
        </label>
        <label>Puesto
            <input name="puesto" maxlength="100" required value="<?= h($editEmployee['puesto'] ?? '') ?>">
        </label>
        <label>Usuario
            <input name="usuario" minlength="3" maxlength="100" pattern="[A-Za-z0-9._-]{3,100}" required value="<?= h($editEmployee['usuario'] ?? '') ?>">
        </label>
        <label>Rol
            <select name="id_rol" required>
                <?php foreach ($roles as $role): ?>
                    <option value="<?= h($role['id_rol']) ?>"<?= selected($editEmployee['id_rol'] ?? '', $role['id_rol']) ?>><?= h($role['nombre_rol']) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <label>Contrasena
            <input name="password" type="password" minlength="6" maxlength="255" placeholder="<?= $editEmployee ? 'Dejar vacia para conservar' : '123456 si se deja vacia' ?>">
        </label>
        <button class="btn btn-primary" type="submit">Guardar</button>
    </form>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead><tr><th>Empleado</th><th>Usuario</th><th>Puesto</th><th>Rol</th><th>Estado</th><th>Registro</th><th></th></tr></thead>
            <tbody>
            <?php foreach ($employees as $employee): ?>
                <tr>
                    <td><strong><?= h(person_role_name($employee['nombre'] ?? '', $employee['apellido'] ?? '', $employee['nombre_rol'] ?? '')) ?></strong></td>
                    <td><?= h($employee['usuario']) ?></td>
                    <td><?= h($employee['puesto']) ?></td>
                    <td><?= h($employee['nombre_rol']) ?></td>
                    <td><?= $employee['estado'] === 'activo' ? badge('Activo', 'ok') : badge('Inactivo', 'danger') ?></td>
                    <td><?= h(date_short($employee['fecha_registro'])) ?></td>
                    <td class="actions">
                        <a class="btn btn-sm" href="index.php?page=empleados&edit=<?= h($employee['id_empleado']) ?>">Editar</a>
                        <form method="post">
                            <?= csrf_field() ?>
                            <input type="hidden" name="action" value="status">
                            <input type="hidden" name="id_empleado" value="<?= h($employee['id_empleado']) ?>">
                            <input type="hidden" name="estado" value="<?= $employee['estado'] === 'activo' ? 'inactivo' : 'activo' ?>">
                            <button class="btn btn-sm <?= $employee['estado'] === 'activo' ? 'btn-danger' : 'btn-primary' ?>" type="submit">
                                <?= $employee['estado'] === 'activo' ? 'Desactivar' : 'Activar' ?>
                            </button>
                        </form>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
</section>

<?php if ($editEmployee): ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Auditoría</p>
                <h2>Historial de cambios</h2>
            </div>
        </div>
        <?php if (!$auditEmployee): ?>
            <?php empty_state('Este empleado no tiene cambios auditados.'); ?>
        <?php else: ?>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Campo</th><th>Anterior</th><th>Nuevo</th><th>Usuario</th><th>Fecha</th></tr></thead>
                    <tbody>
                    <?php foreach ($auditEmployee as $row): ?>
                        <tr>
                            <td><?= h($row['campo_modificado']) ?></td>
                            <td><?= h($row['valor_anterior']) ?></td>
                            <td><?= h($row['valor_nuevo']) ?></td>
                            <td><?= h($row['usuario_modificacion']) ?></td>
                            <td><?= h(date_short($row['fecha_modificacion'])) ?></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </section>
<?php endif; ?>
