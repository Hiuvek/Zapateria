<?php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');

    try {
        if ($action === 'save') {
            $id = post_optional_int('id_proveedor', 'Proveedor');
            $data = [
                post_required_text('nombre_empresa', 'Empresa', 150),
                validated_phone($_POST['telefono'] ?? null),
                validated_email($_POST['correo'] ?? null),
                post_optional_text('direccion', 'Dirección', 255),
            ];

            if ($id) {
                assert_record_exists('proveedores', 'id_proveedor', $id, 'Proveedor');
                execute_sql(
                    "UPDATE proveedores SET nombre_empresa=?, telefono=?, correo=?, direccion=? WHERE id_proveedor=?",
                    array_merge($data, [$id])
                );
                flash('Proveedor actualizado.');
            } else {
                execute_sql(
                    "INSERT INTO proveedores (nombre_empresa, telefono, correo, direccion) VALUES (?,?,?,?)",
                    $data
                );
                flash('Proveedor registrado.');
            }
        }

        if ($action === 'delete' && is_admin()) {
            $id = post_required_int('id_proveedor', 'Proveedor');
            assert_record_exists('proveedores', 'id_proveedor', $id, 'Proveedor');
            $purchases = fetch_one("SELECT COUNT(*) total FROM compras WHERE id_proveedor = ?", [$id])['total'] ?? 0;
            $products = fetch_one("SELECT COUNT(*) total FROM productos WHERE id_proveedor = ?", [$id])['total'] ?? 0;
            if ((int)$purchases > 0 || (int)$products > 0) {
                throw new RuntimeException('El proveedor tiene compras o productos asociados.');
            }
            execute_sql("DELETE FROM proveedores WHERE id_proveedor = ?", [$id]);
            flash('Proveedor eliminado.');
        }
    } catch (Throwable $e) {
        flash('No se pudo completar la acción: ' . $e->getMessage(), 'error');
    }

    redirect_to('proveedores');
}

$search = query_string('q');
$editId = (int)query_string('edit', '0');
$where = '';
$params = [];
if ($search !== '') {
    $where = "WHERE pr.nombre_empresa LIKE ? OR pr.telefono LIKE ? OR pr.correo LIKE ?";
    $like = '%' . $search . '%';
    $params = [$like, $like, $like];
}

$providers = fetch_all(
    "SELECT pr.*,
            (SELECT COUNT(*) FROM compras c WHERE c.id_proveedor = pr.id_proveedor) compras,
            (SELECT COUNT(*) FROM productos p WHERE p.id_proveedor = pr.id_proveedor) productos,
            (SELECT COALESCE(SUM(c.total_compra),0) FROM compras c WHERE c.id_proveedor = pr.id_proveedor) total_compras
     FROM proveedores pr
     $where
     ORDER BY pr.nombre_empresa",
    $params
);
$editProvider = $editId ? fetch_one("SELECT * FROM proveedores WHERE id_proveedor = ?", [$editId]) : null;
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Proveedores</p>
        <h2>Registro y consulta</h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="proveedores">
        <input name="q" value="<?= h($search) ?>" placeholder="Empresa, teléfono o correo">
        <button class="btn btn-light" type="submit">Buscar</button>
        <a class="btn btn-light" href="index.php?page=proveedores">Limpiar</a>
    </form>
</section>

<section class="panel">
    <div class="panel-header">
        <div>
            <p class="eyebrow"><?= $editProvider ? 'Editar' : 'Nuevo' ?></p>
            <h2><?= $editProvider ? h($editProvider['nombre_empresa']) : 'Registrar proveedor' ?></h2>
        </div>
        <?php if ($editProvider): ?>
            <a class="btn btn-light" href="index.php?page=proveedores">Cancelar edición</a>
        <?php endif; ?>
    </div>
    <form method="post" class="form-grid">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="id_proveedor" value="<?= h($editProvider['id_proveedor'] ?? '') ?>">
        <label>Empresa
            <input name="nombre_empresa" maxlength="150" required value="<?= h($editProvider['nombre_empresa'] ?? '') ?>">
        </label>
        <label>Teléfono
            <input name="telefono" maxlength="20" pattern="[0-9+(). \-]{7,20}" value="<?= h($editProvider['telefono'] ?? '') ?>">
        </label>
        <label>Correo
            <input name="correo" type="email" maxlength="100" value="<?= h($editProvider['correo'] ?? '') ?>">
        </label>
        <label>Dirección
            <input name="direccion" maxlength="255" value="<?= h($editProvider['direccion'] ?? '') ?>">
        </label>
        <button class="btn btn-primary" type="submit">Guardar</button>
    </form>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead><tr><th>Empresa</th><th>Contacto</th><th>Dirección</th><th>Compras</th><th>Productos</th><th>Total compras</th><th></th></tr></thead>
            <tbody>
            <?php foreach ($providers as $provider): ?>
                <tr>
                    <td><strong><?= h($provider['nombre_empresa']) ?></strong></td>
                    <td><?= h($provider['telefono']) ?><br><small><?= h($provider['correo']) ?></small></td>
                    <td><?= h($provider['direccion']) ?></td>
                    <td><?= h($provider['compras']) ?></td>
                    <td><?= h($provider['productos']) ?></td>
                    <td><?= money($provider['total_compras']) ?></td>
                    <td class="actions">
                        <a class="btn btn-sm" href="index.php?page=proveedores&edit=<?= h($provider['id_proveedor']) ?>">Editar</a>
                        <?php if (is_admin()): ?>
                            <form method="post">
                                <?= csrf_field() ?>
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="id_proveedor" value="<?= h($provider['id_proveedor']) ?>">
                                <button class="btn btn-sm btn-danger" data-confirm="Eliminar proveedor?" type="submit">Eliminar</button>
                            </form>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$providers): ?>
        <?php empty_state('No se encontraron proveedores.'); ?>
    <?php endif; ?>
</section>
