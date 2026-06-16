<?php
$reports = [
    'ventas' => 'Ventas',
    'productos' => 'Productos',
    'devoluciones' => 'Devoluciones',
    'compras' => 'Compras',
    'rentabilidad' => 'Rentabilidad',
    'desempeno' => 'Desempeño vendedores',
    'stock' => 'Stock actual',
    'rotacion' => 'Rotación inventario',
    'clientes' => 'Clientes frecuentes',
    'motivos' => 'Motivos devolución',
];

$tab = query_string('tab', 'ventas');
if (!isset($reports[$tab])) {
    $tab = 'ventas';
}

$from = query_date('from');
$to = query_date('to');

function date_filter(string $column, array &$params): string
{
    $where = [];
    $from = query_date('from');
    $to = query_date('to');
    if ($from !== '') {
        $where[] = "DATE($column) >= ?";
        $params[] = $from;
    }
    if ($to !== '') {
        $where[] = "DATE($column) <= ?";
        $params[] = $to;
    }
    return $where ? 'WHERE ' . implode(' AND ', $where) : '';
}

$params = [];
$columns = [];
$rows = [];

switch ($tab) {
    case 'productos':
        $where = date_filter('v.fecha_venta', $params);
        $columns = ['Producto', 'Marca', 'Categoría', 'Unidades', 'Ingresos'];
        $rows = fetch_all(
            "SELECT p.nombre_producto Producto, m.nombre_marca Marca, c.nombre_categoria `Categoría`,
                    SUM(dv.cantidad) Unidades, SUM(dv.subtotal) Ingresos
             FROM detalle_venta dv
             JOIN ventas v ON dv.id_venta = v.id_venta
             JOIN productos p ON dv.id_producto = p.id_producto
             LEFT JOIN marcas m ON p.id_marca = m.id_marca
             LEFT JOIN categorias c ON p.id_categoria = c.id_categoria
             $where
             GROUP BY p.id_producto, p.nombre_producto, m.nombre_marca, c.nombre_categoria
             ORDER BY Unidades DESC",
            $params
        );
        break;

    case 'devoluciones':
        $where = date_filter('d.fecha_devolucion', $params);
        $columns = ['Fecha', 'Venta', 'Producto', 'Talla', 'Cantidad', 'Motivo', 'Empleado'];
        $rows = fetch_all(
            "SELECT d.fecha_devolucion Fecha, d.id_venta Venta, p.nombre_producto Producto,
                    CONCAT(t.numero_talla,' ',t.sistema_talla) Talla, d.cantidad Cantidad,
                    d.motivo Motivo, CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') Empleado
             FROM devoluciones d
             JOIN productos p ON d.id_producto = p.id_producto
             JOIN tallas t ON d.id_talla = t.id_talla
             JOIN empleados e ON d.id_empleado = e.id_empleado
             JOIN roles r ON e.id_rol = r.id_rol
             $where
             ORDER BY d.fecha_devolucion DESC",
            $params
        );
        break;

    case 'compras':
        $where = date_filter('c.fecha_compra', $params);
        $columns = ['Fecha', 'Folio', 'Proveedor', 'Total'];
        $rows = fetch_all(
            "SELECT c.fecha_compra Fecha, c.id_compra Folio, p.nombre_empresa Proveedor, c.total_compra Total
             FROM compras c
             LEFT JOIN proveedores p ON c.id_proveedor = p.id_proveedor
             $where
             ORDER BY c.fecha_compra DESC",
            $params
        );
        break;

    case 'rentabilidad':
        $where = date_filter('v.fecha_venta', $params);
        $columns = ['Producto', 'Unidades', 'Ingresos', 'Costo estimado', 'Utilidad'];
        $rows = fetch_all(
            "SELECT p.nombre_producto Producto,
                    SUM(dv.cantidad) Unidades,
                    SUM(dv.subtotal) Ingresos,
                    SUM(dv.cantidad * p.precio_compra) `Costo estimado`,
                    SUM(dv.subtotal - (dv.cantidad * p.precio_compra)) Utilidad
             FROM detalle_venta dv
             JOIN ventas v ON dv.id_venta = v.id_venta
             JOIN productos p ON dv.id_producto = p.id_producto
             $where
             GROUP BY p.id_producto, p.nombre_producto
             ORDER BY Utilidad DESC",
            $params
        );
        break;

    case 'desempeno':
        $where = date_filter('v.fecha_venta', $params);
        $columns = ['Empleado', 'Ventas', 'Total vendido', 'Ticket promedio', 'Devoluciones'];
        $rows = fetch_all(
            "SELECT CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') Empleado,
                    COUNT(DISTINCT v.id_venta) Ventas,
                    COALESCE(SUM(v.total_venta),0) `Total vendido`,
                    COALESCE(AVG(v.total_venta),0) `Ticket promedio`,
                    (SELECT COUNT(*) FROM devoluciones d WHERE d.id_empleado = e.id_empleado) Devoluciones
             FROM empleados e
             JOIN roles r ON e.id_rol = r.id_rol
             LEFT JOIN ventas v ON e.id_empleado = v.id_empleado
             $where
             GROUP BY e.id_empleado, e.nombre, e.apellido, r.nombre_rol
             ORDER BY `Total vendido` DESC",
            $params
        );
        break;

    case 'stock':
        $columns = ['Producto', 'Color', 'Género', 'Talla', 'Stock', 'Mínimo', 'Estado'];
        $rows = fetch_all(
            "SELECT nombre_producto Producto,
                    color Color,
                    genero `Género`,
                    CONCAT(numero_talla,' ',sistema_talla) Talla,
                    stock Stock,
                    stock_minimo `Mínimo`,
                    estado_stock Estado
             FROM v_stock_actual
             ORDER BY estado_stock, nombre_producto, CAST(numero_talla AS DECIMAL(10,2))"
        );
        break;

    case 'rotacion':
        $whereSales = date_filter('v.fecha_venta', $params);
        $columns = ['Producto', 'Talla', 'Stock actual', 'Vendido', 'Comprado'];
        $rows = fetch_all(
            "SELECT p.nombre_producto Producto,
                    CONCAT(t.numero_talla,' ',t.sistema_talla) Talla,
                    i.stock `Stock actual`,
                    COALESCE(SUM(dv.cantidad),0) Vendido,
                    COALESCE((
                        SELECT SUM(dc.cantidad)
                        FROM detalle_compra dc
                        JOIN compras c ON dc.id_compra = c.id_compra
                        WHERE dc.id_producto = p.id_producto AND dc.id_talla = t.id_talla
                    ),0) Comprado
             FROM inventario i
             JOIN productos p ON i.id_producto = p.id_producto
             JOIN tallas t ON i.id_talla = t.id_talla
             LEFT JOIN detalle_venta dv ON p.id_producto = dv.id_producto AND t.id_talla = dv.id_talla
             LEFT JOIN ventas v ON dv.id_venta = v.id_venta
             $whereSales
             GROUP BY p.id_producto, t.id_talla, p.nombre_producto, t.numero_talla, t.sistema_talla, i.stock
             ORDER BY Vendido ASC, i.stock DESC",
            $params
        );
        break;

    case 'clientes':
        $where = date_filter('v.fecha_venta', $params);
        $columns = ['Cliente', 'Ventas', 'Total comprado', 'Última compra'];
        $rows = fetch_all(
            "SELECT CONCAT(c.nombre,' ',c.apellido) Cliente,
                    COUNT(v.id_venta) Ventas,
                    SUM(v.total_venta) `Total comprado`,
                    MAX(v.fecha_venta) `Última compra`
             FROM clientes c
             JOIN ventas v ON c.id_cliente = v.id_cliente
             $where
             GROUP BY c.id_cliente, c.nombre, c.apellido
             ORDER BY Ventas DESC, `Total comprado` DESC",
            $params
        );
        break;

    case 'motivos':
        $where = date_filter('d.fecha_devolucion', $params);
        $columns = ['Motivo', 'Eventos', 'Piezas'];
        $rows = fetch_all(
            "SELECT d.motivo Motivo, COUNT(*) Eventos, SUM(d.cantidad) Piezas
             FROM devoluciones d
             $where
             GROUP BY d.motivo
             ORDER BY Eventos DESC, Piezas DESC",
            $params
        );
        break;

    case 'ventas':
    default:
        $where = date_filter('v.fecha_venta', $params);
        $columns = ['Fecha', 'Folio', 'Cliente', 'Empleado', 'Total'];
        $rows = fetch_all(
            "SELECT v.fecha_venta Fecha, v.id_venta Folio,
                    IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') Cliente,
                    CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') Empleado,
                    v.total_venta Total
             FROM ventas v
             JOIN empleados e ON v.id_empleado = e.id_empleado
             JOIN roles r ON e.id_rol = r.id_rol
             LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
             $where
             ORDER BY v.fecha_venta DESC",
            $params
        );
        break;
}
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Reportes</p>
        <h2><?= h($reports[$tab]) ?></h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="reportes">
        <input type="hidden" name="tab" value="<?= h($tab) ?>">
        <input name="from" type="date" value="<?= h($from) ?>">
        <input name="to" type="date" value="<?= h($to) ?>">
        <button class="btn btn-light" type="submit">Filtrar</button>
        <button class="btn btn-primary" type="button" onclick="window.print()">Imprimir</button>
    </form>
</section>

<section class="tabs">
    <?php foreach ($reports as $key => $label): ?>
        <a class="<?= $tab === $key ? 'active' : '' ?>" href="index.php?page=reportes&tab=<?= h($key) ?>"><?= h($label) ?></a>
    <?php endforeach; ?>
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
                        <?php
                        $value = $row[$column] ?? '';
                        $isMoney = in_array($column, ['Total', 'Ingresos', 'Costo estimado', 'Utilidad', 'Total vendido', 'Ticket promedio', 'Total comprado'], true);
                        $isDate = in_array($column, ['Fecha', 'Última compra'], true);
                        ?>
                        <td><?= $isMoney ? money($value) : h($isDate ? date_short($value) : (string)$value) ?></td>
                    <?php endforeach; ?>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$rows): ?>
        <?php empty_state('No hay datos para este reporte.'); ?>
    <?php endif; ?>
</section>
