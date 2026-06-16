<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');

    try {
        if ($action === 'save') {
            $id = post_optional_int('id_cliente', 'Cliente');
            $data = [
                post_required_text('nombre', 'Nombre', 100),
                post_optional_text('apellido', 'Apellido', 100),
                validated_phone($_POST['telefono'] ?? null),
                validated_email($_POST['correo'] ?? null),
                post_optional_text('direccion', 'Dirección', 255),
            ];

            if ($id) {
                assert_record_exists('clientes', 'id_cliente', $id, 'Cliente');
                execute_sql(
                    "UPDATE clientes SET nombre=?, apellido=?, telefono=?, correo=?, direccion=? WHERE id_cliente=?",
                    array_merge($data, [$id])
                );
                flash('Cliente actualizado.');
            } else {
                execute_sql(
                    "INSERT INTO clientes (nombre, apellido, telefono, correo, direccion) VALUES (?,?,?,?,?)",
                    $data
                );
                flash('Cliente registrado.');
            }
        }

        if ($action === 'delete') {
            $id = post_required_int('id_cliente', 'Cliente');
            assert_record_exists('clientes', 'id_cliente', $id, 'Cliente');
            $sales = fetch_one("SELECT COUNT(*) total FROM ventas WHERE id_cliente = ?", [$id])['total'] ?? 0;
            if ((int)$sales > 0) {
                throw new RuntimeException('El cliente tiene ventas registradas.');
            }
            execute_sql("DELETE FROM clientes WHERE id_cliente = ?", [$id]);
            flash('Cliente eliminado.');
        }
    } catch (Throwable $e) {
        flash('No se pudo completar la acción: ' . $e->getMessage(), 'error');
    }

    redirect_to('clientes');
}

$search = query_string('q');
$editId = (int)query_string('edit', '0');
$where = '';
$params = [];
if ($search !== '') {
    $where = "WHERE CONCAT(nombre,' ',apellido) LIKE ? OR telefono LIKE ? OR correo LIKE ?";
    $like = '%' . $search . '%';
    $params = [$like, $like, $like];
}

$customers = fetch_all(
    "SELECT c.*,
            COUNT(v.id_venta) ventas,
            COALESCE(SUM(v.total_venta),0) total_comprado
     FROM clientes c
     LEFT JOIN ventas v ON c.id_cliente = v.id_cliente
     $where
     GROUP BY c.id_cliente
     ORDER BY c.nombre, c.apellido",
    $params
);
$editCustomer = $editId ? fetch_one("SELECT * FROM clientes WHERE id_cliente = ?", [$editId]) : null;
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Clientes</p>
        <h2>Registro y consulta</h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="clientes">
        <input name="q" value="<?= h($search) ?>" placeholder="Nombre, teléfono o correo">
        <button class="btn btn-light" type="submit">Buscar</button>
        <a class="btn btn-light" href="index.php?page=clientes">Limpiar</a>
    </form>
</section>

<section class="panel">
    <div class="panel-header">
        <div>
            <p class="eyebrow"><?= $editCustomer ? 'Editar' : 'Nuevo' ?></p>
            <h2><?= $editCustomer ? h($editCustomer['nombre'] . ' ' . $editCustomer['apellido']) : 'Registrar cliente' ?></h2>
        </div>
        <?php if ($editCustomer): ?>
            <a class="btn btn-light" href="index.php?page=clientes">Cancelar edición</a>
        <?php endif; ?>
    </div>
    <form method="post" class="form-grid">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="id_cliente" value="<?= h($editCustomer['id_cliente'] ?? '') ?>">
        <label>Nombre
            <input name="nombre" maxlength="100" required value="<?= h($editCustomer['nombre'] ?? '') ?>">
        </label>
        <label>Apellido
            <input name="apellido" maxlength="100" value="<?= h($editCustomer['apellido'] ?? '') ?>">
        </label>
        <label>Teléfono
            <input name="telefono" maxlength="20" pattern="[0-9+(). \-]{7,20}" value="<?= h($editCustomer['telefono'] ?? '') ?>">
        </label>
        <label>Correo
            <input name="correo" type="email" maxlength="100" value="<?= h($editCustomer['correo'] ?? '') ?>">
        </label>
        <label class="grid-span-3">Dirección
            <input name="direccion" maxlength="255" value="<?= h($editCustomer['direccion'] ?? '') ?>">
        </label>
        <button class="btn btn-primary" type="submit">Guardar</button>
    </form>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead><tr><th>Cliente</th><th>Contacto</th><th>Dirección</th><th>Ventas</th><th>Total comprado</th><th>Registro</th><th></th></tr></thead>
            <tbody>
            <?php foreach ($customers as $customer): ?>
                <tr>
                    <td><strong><?= h($customer['nombre'] . ' ' . $customer['apellido']) ?></strong></td>
                    <td><?= h($customer['telefono']) ?><br><small><?= h($customer['correo']) ?></small></td>
                    <td><?= h($customer['direccion']) ?></td>
                    <td><?= h($customer['ventas']) ?></td>
                    <td><?= money($customer['total_comprado']) ?></td>
                    <td><?= h(date_short($customer['fecha_registro'])) ?></td>
                    <td class="actions">
                        <a class="btn btn-sm" href="index.php?page=clientes&edit=<?= h($customer['id_cliente']) ?>">Editar</a>
                        <form method="post">
                            <?= csrf_field() ?>
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="id_cliente" value="<?= h($customer['id_cliente']) ?>">
                            <button class="btn btn-sm btn-danger" data-confirm="Eliminar cliente?" type="submit">Eliminar</button>
                        </form>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$customers): ?>
        <?php empty_state('No se encontraron clientes.'); ?>
    <?php endif; ?>
</section>
