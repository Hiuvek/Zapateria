<?php
if (!is_admin() && !is_almacenista()) {
    include __DIR__ . '/403.php';
    return;
}

$catalogs = [
    'marcas' => [
        'title' => 'Marcas',
        'table' => 'marcas',
        'id' => 'id_marca',
        'fields' => ['nombre_marca' => 'Nombre', 'pais_origen' => 'País de origen'],
        'order' => 'nombre_marca',
        'delete_check' => ['productos', 'id_marca', 'La marca tiene productos asociados.'],
    ],
    'categorias' => [
        'title' => 'Categorías',
        'table' => 'categorias',
        'id' => 'id_categoria',
        'fields' => ['nombre_categoria' => 'Nombre', 'descripcion' => 'Descripción'],
        'order' => 'nombre_categoria',
        'delete_check' => ['productos', 'id_categoria', 'La categoría tiene productos asociados.'],
    ],
    'tallas' => [
        'title' => 'Tallas',
        'table' => 'tallas',
        'id' => 'id_talla',
        'fields' => ['numero_talla' => 'Numero', 'sistema_talla' => 'Sistema'],
        'order' => 'sistema_talla, CAST(numero_talla AS DECIMAL(10,2))',
        'delete_check' => ['inventario', 'id_talla', 'La talla tiene inventario asociado.'],
    ],
];

$tab = query_string('tab', 'marcas');
if (!isset($catalogs[$tab])) {
    $tab = 'marcas';
}
$catalog = $catalogs[$tab];
$fieldLimits = [
    'nombre_marca' => 100,
    'pais_origen' => 100,
    'nombre_categoria' => 100,
    'descripcion' => 255,
    'numero_talla' => 10,
    'sistema_talla' => 20,
];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');
    $tab = post_string('tab', $tab);
    $catalog = $catalogs[$tab] ?? $catalogs['marcas'];

    try {
        if ($action === 'save') {
            $id = post_optional_int('id', 'Registro');
            $columns = array_keys($catalog['fields']);
            $values = array_map(
                fn($field) => post_required_text($field, $catalog['fields'][$field], $fieldLimits[$field] ?? 255),
                $columns
            );

            if ($id) {
                assert_record_exists($catalog['table'], $catalog['id'], $id, 'Registro');
                $set = implode(', ', array_map(fn($field) => "$field = ?", $columns));
                execute_sql(
                    "UPDATE {$catalog['table']} SET $set WHERE {$catalog['id']} = ?",
                    array_merge($values, [$id])
                );
                flash($catalog['title'] . ': registro actualizado.');
            } else {
                $placeholders = implode(',', array_fill(0, count($columns), '?'));
                execute_sql(
                    "INSERT INTO {$catalog['table']} (" . implode(',', $columns) . ") VALUES ($placeholders)",
                    $values
                );
                flash($catalog['title'] . ': registro creado.');
            }
        }

        if ($action === 'delete') {
            $id = post_required_int('id', 'Registro');
            assert_record_exists($catalog['table'], $catalog['id'], $id, 'Registro');
            [$refTable, $refColumn, $message] = $catalog['delete_check'];
            $linked = fetch_one("SELECT COUNT(*) total FROM $refTable WHERE $refColumn = ?", [$id])['total'] ?? 0;
            if ((int)$linked > 0) {
                throw new RuntimeException($message);
            }
            execute_sql("DELETE FROM {$catalog['table']} WHERE {$catalog['id']} = ?", [$id]);
            flash($catalog['title'] . ': registro eliminado.');
        }
    } catch (Throwable $e) {
        flash('No se pudo completar la acción: ' . $e->getMessage(), 'error');
    }

    redirect_to('catalogos', ['tab' => $tab]);
}

$editId = (int)query_string('edit', '0');
$rows = fetch_all("SELECT * FROM {$catalog['table']} ORDER BY {$catalog['order']}");
$editRow = $editId ? fetch_one("SELECT * FROM {$catalog['table']} WHERE {$catalog['id']} = ?", [$editId]) : null;
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Administrador</p>
        <h2>Gestión de catálogos</h2>
    </div>
    <a class="btn btn-light" href="index.php?page=proveedores">Proveedores</a>
</section>

<section class="tabs">
    <?php foreach ($catalogs as $key => $item): ?>
        <a class="<?= $tab === $key ? 'active' : '' ?>" href="index.php?page=catalogos&tab=<?= h($key) ?>"><?= h($item['title']) ?></a>
    <?php endforeach; ?>
</section>

<section class="panel">
    <div class="panel-header">
        <div>
            <p class="eyebrow"><?= $editRow ? 'Editar' : 'Nuevo' ?></p>
            <h2><?= h($catalog['title']) ?></h2>
        </div>
        <?php if ($editRow): ?>
            <a class="btn btn-light" href="index.php?page=catalogos&tab=<?= h($tab) ?>">Cancelar edición</a>
        <?php endif; ?>
    </div>
    <form method="post" class="form-grid">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="tab" value="<?= h($tab) ?>">
        <input type="hidden" name="id" value="<?= h($editRow[$catalog['id']] ?? '') ?>">
        <?php foreach ($catalog['fields'] as $field => $label): ?>
            <label><?= h($label) ?>
                <input name="<?= h($field) ?>" maxlength="<?= h((string)($fieldLimits[$field] ?? 255)) ?>" required value="<?= h($editRow[$field] ?? '') ?>">
            </label>
        <?php endforeach; ?>
        <button class="btn btn-primary" type="submit">Guardar</button>
    </form>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <?php foreach ($catalog['fields'] as $label): ?>
                        <th><?= h($label) ?></th>
                    <?php endforeach; ?>
                    <th></th>
                </tr>
            </thead>
            <tbody>
            <?php foreach ($rows as $row): ?>
                <tr>
                    <?php foreach ($catalog['fields'] as $field => $label): ?>
                        <td><?= h($row[$field]) ?></td>
                    <?php endforeach; ?>
                    <td class="actions">
                        <a class="btn btn-sm" href="index.php?page=catalogos&tab=<?= h($tab) ?>&edit=<?= h($row[$catalog['id']]) ?>">Editar</a>
                        <form method="post">
                            <?= csrf_field() ?>
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="tab" value="<?= h($tab) ?>">
                            <input type="hidden" name="id" value="<?= h($row[$catalog['id']]) ?>">
                            <button class="btn btn-sm btn-danger" data-confirm="Eliminar registro?" type="submit">Eliminar</button>
                        </form>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$rows): ?>
        <?php empty_state('No hay registros en este catalogo.'); ?>
    <?php endif; ?>
</section>
