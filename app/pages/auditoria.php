<?php
if (!is_admin()) {
    include __DIR__ . '/403.php';
    return;
}

$module = query_string('module', 'inventario');
$from = query_date('from');
$to = query_date('to');

$params = [];
$where = [];
$dateColumn = $module === 'empleados' ? 'ae.fecha_modificacion' : ($module === 'productos' ? 'ap.fecha_modificacion' : 'ai.fecha_movimiento');
if ($from !== '') {
    $where[] = "DATE($dateColumn) >= ?";
    $params[] = $from;
}
if ($to !== '') {
    $where[] = "DATE($dateColumn) <= ?";
    $params[] = $to;
}
$whereSql = $where ? 'WHERE ' . implode(' AND ', $where) : '';

if ($module === 'productos') {
    $title = 'Auditoría de productos';
    $columns = ['Fecha', 'Producto', 'Acción', 'Anterior', 'Nuevo', 'Usuario'];
    $rows = fetch_all(
        "SELECT ap.fecha_modificacion Fecha, p.nombre_producto Producto, ap.accion `Acción`,
                ap.valor_anterior Anterior, ap.valor_nuevo Nuevo, ap.usuario_modificacion Usuario
         FROM auditoria_productos ap
         LEFT JOIN productos p ON ap.id_producto = p.id_producto
         $whereSql
         ORDER BY ap.fecha_modificacion DESC",
        $params
    );
} elseif ($module === 'empleados') {
    $title = 'Auditoría de empleados';
    $columns = ['Fecha', 'Empleado', 'Campo', 'Anterior', 'Nuevo', 'Usuario'];
    $rows = fetch_all(
        "SELECT ae.fecha_modificacion Fecha, CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') Empleado,
                ae.campo_modificado Campo, ae.valor_anterior Anterior, ae.valor_nuevo Nuevo,
                ae.usuario_modificacion Usuario
         FROM auditoria_empleados ae
         LEFT JOIN empleados e ON ae.id_empleado = e.id_empleado
         LEFT JOIN roles r ON e.id_rol = r.id_rol
         $whereSql
         ORDER BY ae.fecha_modificacion DESC",
        $params
    );
} else {
    $module = 'inventario';
    $title = 'Auditoría de inventario';
    $columns = ['Fecha', 'Producto', 'Talla', 'Antes', 'Ahora', 'Tipo', 'Usuario'];
    $rows = fetch_all(
        "SELECT ai.fecha_movimiento Fecha, p.nombre_producto Producto,
                CONCAT(t.numero_talla,' ',t.sistema_talla) Talla,
                ai.stock_anterior Antes, ai.stock_nuevo Ahora, ai.tipo_movimiento Tipo,
                ai.usuario_modificacion Usuario
         FROM auditoria_inventario ai
         JOIN productos p ON ai.id_producto = p.id_producto
         JOIN tallas t ON ai.id_talla = t.id_talla
         $whereSql
         ORDER BY ai.fecha_movimiento DESC",
        $params
    );
}
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Administrador</p>
        <h2><?= h($title) ?></h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="auditoria">
        <select name="module">
            <option value="inventario"<?= selected($module, 'inventario') ?>>Inventario</option>
            <option value="productos"<?= selected($module, 'productos') ?>>Productos</option>
            <option value="empleados"<?= selected($module, 'empleados') ?>>Empleados</option>
        </select>
        <input name="from" type="date" value="<?= h($from) ?>">
        <input name="to" type="date" value="<?= h($to) ?>">
        <button class="btn btn-light" type="submit">Filtrar</button>
    </form>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <?php foreach ($columns as $column): ?>
                        <th><?= h($column) ?></th>
                    <?php endforeach; ?>
                </tr>
            </thead>
            <tbody>
            <?php foreach ($rows as $row): ?>
                <tr>
                    <?php foreach ($columns as $column): ?>
                        <td><?= h($column === 'Fecha' ? date_short($row[$column] ?? '') : (string)($row[$column] ?? '')) ?></td>
                    <?php endforeach; ?>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$rows): ?>
        <?php empty_state('No hay movimientos para mostrar.'); ?>
    <?php endif; ?>
</section>
