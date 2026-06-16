<?php
$user = current_user();
$employeeId = (int)$user['id_empleado'];

if (is_vendedor()) {
    $metrics = [
        ['Mis ventas hoy', fetch_one("SELECT COALESCE(SUM(total_venta),0) total FROM ventas WHERE id_empleado = ? AND DATE(fecha_venta)=CURDATE()", [$employeeId])['total'] ?? 0, true],
        ['Mis ventas del mes', fetch_one("SELECT COALESCE(SUM(total_venta),0) total FROM ventas WHERE id_empleado = ? AND YEAR(fecha_venta)=YEAR(CURDATE()) AND MONTH(fecha_venta)=MONTH(CURDATE())", [$employeeId])['total'] ?? 0, true],
        ['Devoluciones hoy', fetch_one("SELECT COUNT(*) total FROM devoluciones WHERE id_empleado = ? AND DATE(fecha_devolucion)=CURDATE()", [$employeeId])['total'] ?? 0, false],
        ['Clientes atendidos hoy', fetch_one("SELECT COUNT(DISTINCT id_cliente) total FROM ventas WHERE id_empleado = ? AND id_cliente IS NOT NULL AND DATE(fecha_venta)=CURDATE()", [$employeeId])['total'] ?? 0, false],
    ];
    $latestSales = fetch_all(
        "SELECT v.id_venta, v.fecha_venta, v.total_venta, IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') cliente
         FROM ventas v
         LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
         WHERE v.id_empleado = ?
         ORDER BY v.fecha_venta DESC
         LIMIT 5",
        [$employeeId]
    );
} elseif (is_almacenista()) {
    $metrics = [
        ['Compras hoy', fetch_one("SELECT COALESCE(SUM(total_compra),0) total FROM compras WHERE DATE(fecha_compra)=CURDATE()")['total'] ?? 0, true],
        ['Compras del mes', fetch_one("SELECT COALESCE(SUM(total_compra),0) total FROM compras WHERE YEAR(fecha_compra)=YEAR(CURDATE()) AND MONTH(fecha_compra)=MONTH(CURDATE())")['total'] ?? 0, true],
        ['Productos con stock bajo', fetch_one("SELECT COUNT(*) total FROM v_stock_bajo")['total'] ?? 0, false],
        ['Proveedores', fetch_one("SELECT COUNT(*) total FROM proveedores")['total'] ?? 0, false],
    ];
    $latestPurchases = fetch_all(
        "SELECT c.id_compra, c.fecha_compra, c.total_compra, p.nombre_empresa
         FROM compras c
         LEFT JOIN proveedores p ON c.id_proveedor = p.id_proveedor
         ORDER BY c.fecha_compra DESC
         LIMIT 5"
    );
} else {
    $metrics = [
        ['Ventas hoy', fetch_one("SELECT COALESCE(SUM(total_venta),0) total FROM ventas WHERE DATE(fecha_venta)=CURDATE()")['total'] ?? 0, true],
        ['Ventas del mes', fetch_one("SELECT COALESCE(SUM(total_venta),0) total FROM ventas WHERE YEAR(fecha_venta)=YEAR(CURDATE()) AND MONTH(fecha_venta)=MONTH(CURDATE())")['total'] ?? 0, true],
        ['Compras del mes', fetch_one("SELECT COALESCE(SUM(total_compra),0) total FROM compras WHERE YEAR(fecha_compra)=YEAR(CURDATE()) AND MONTH(fecha_compra)=MONTH(CURDATE())")['total'] ?? 0, true],
        ['Stock bajo', fetch_one("SELECT COUNT(*) total FROM v_stock_bajo")['total'] ?? 0, false],
    ];
    $topProducts = fetch_all("SELECT nombre_producto, total_unidades_vendidas, total_ingresos FROM v_ventas_por_producto ORDER BY total_unidades_vendidas DESC LIMIT 5");
    $auditRows = is_admin()
        ? fetch_all(
            "SELECT p.nombre_producto, t.numero_talla, ai.stock_anterior, ai.stock_nuevo, ai.tipo_movimiento, ai.fecha_movimiento
             FROM auditoria_inventario ai
             JOIN productos p ON ai.id_producto = p.id_producto
             JOIN tallas t ON ai.id_talla = t.id_talla
             ORDER BY ai.fecha_movimiento DESC
             LIMIT 5"
        )
        : [];
}

$stockLow = fetch_all("SELECT nombre_producto, numero_talla, sistema_talla, stock, stock_minimo FROM v_stock_bajo ORDER BY nombre_producto LIMIT 8");
$metricIcons = ['ventas', 'reportes', 'compras', 'inventario'];
?>

<section class="grid grid-4">
    <?php foreach ($metrics as $index => [$label, $value, $isMoney]): ?>
        <article class="metric">
            <span class="metric-label"><?= icon($metricIcons[$index] ?? 'spark', 'metric-icon') ?> <?= h($label) ?></span>
            <strong><?= $isMoney ? money($value) : h((string)$value) ?></strong>
        </article>
    <?php endforeach; ?>
</section>

<?php if (is_vendedor()): ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Turno</p>
                <h2 class="section-title"><?= icon('ventas', 'title-icon') ?> Mis últimas ventas</h2>
            </div>
            <a class="btn btn-primary" href="index.php?page=ventas&mode=nueva"><?= icon('plus') ?> Nueva venta</a>
        </div>
        <?php if (!$latestSales): ?>
            <?php empty_state('Todavía no hay ventas registradas para este vendedor.'); ?>
        <?php else: ?>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Folio</th><th>Fecha</th><th>Cliente</th><th>Total</th><th></th></tr></thead>
                    <tbody>
                    <?php foreach ($latestSales as $sale): ?>
                        <tr>
                            <td>#<?= h($sale['id_venta']) ?></td>
                            <td><?= h(date_short($sale['fecha_venta'])) ?></td>
                            <td><?= h($sale['cliente']) ?></td>
                            <td><?= money($sale['total_venta']) ?></td>
                            <td><a class="btn btn-sm" href="index.php?page=ventas&mode=detalle&id=<?= h($sale['id_venta']) ?>">Ver</a></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </section>
<?php elseif (is_almacenista()): ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Compras</p>
                <h2 class="section-title"><?= icon('compras', 'title-icon') ?> Últimas compras</h2>
            </div>
            <a class="btn btn-primary" href="index.php?page=compras&mode=nueva"><?= icon('plus') ?> Registrar compra</a>
        </div>
        <?php if (empty($latestPurchases)): ?>
            <?php empty_state('No hay compras registradas.'); ?>
        <?php else: ?>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Folio</th><th>Fecha</th><th>Proveedor</th><th>Total</th><th></th></tr></thead>
                    <tbody>
                    <?php foreach ($latestPurchases as $purchase): ?>
                        <tr>
                            <td>#<?= h($purchase['id_compra']) ?></td>
                            <td><?= h(date_short($purchase['fecha_compra'])) ?></td>
                            <td><?= h($purchase['nombre_empresa']) ?></td>
                            <td><?= money($purchase['total_compra']) ?></td>
                            <td><a class="btn btn-sm" href="index.php?page=compras&mode=detalle&id=<?= h($purchase['id_compra']) ?>">Ver</a></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </section>
<?php else: ?>
    <section class="grid grid-2">
        <article class="panel">
            <div class="panel-header">
                <div>
                    <p class="eyebrow">Productos</p>
                    <h2 class="section-title"><?= icon('productos', 'title-icon') ?> Mas vendidos</h2>
                </div>
            </div>
            <?php if (empty($topProducts)): ?>
                <?php empty_state('No hay datos de ventas para mostrar.'); ?>
            <?php else: ?>
                <div class="table-wrap">
                    <table>
                        <thead><tr><th>Producto</th><th>Unidades</th><th>Ingresos</th></tr></thead>
                        <tbody>
                        <?php foreach ($topProducts as $product): ?>
                            <tr>
                                <td><?= h($product['nombre_producto']) ?></td>
                                <td><?= h($product['total_unidades_vendidas']) ?></td>
                                <td><?= money($product['total_ingresos']) ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
            <?php endif; ?>
        </article>

        <article class="panel">
            <div class="panel-header">
                <div>
                    <p class="eyebrow"><?= is_admin() ? 'Auditoría' : 'Alertas' ?></p>
                    <h2 class="section-title"><?= icon(is_admin() ? 'auditoria' : 'alert', 'title-icon') ?> <?= is_admin() ? 'Movimientos recientes' : 'Stock bajo' ?></h2>
                </div>
            </div>
            <?php if (is_admin()): ?>
                <?php if (empty($auditRows)): ?>
                    <?php empty_state('Aún no hay movimientos de auditoría.'); ?>
                <?php else: ?>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Producto</th><th>Talla</th><th>Antes</th><th>Ahora</th><th>Tipo</th></tr></thead>
                            <tbody>
                            <?php foreach ($auditRows as $row): ?>
                                <tr>
                                    <td><?= h($row['nombre_producto']) ?></td>
                                    <td><?= h($row['numero_talla']) ?></td>
                                    <td><?= h($row['stock_anterior']) ?></td>
                                    <td><?= h($row['stock_nuevo']) ?></td>
                                    <td><?= h($row['tipo_movimiento']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            <?php else: ?>
                <?php if (empty($stockLow)): ?>
                    <?php empty_state('No hay productos con stock bajo.'); ?>
                <?php else: ?>
                    <div class="table-wrap">
                        <table>
                            <thead><tr><th>Producto</th><th>Talla</th><th>Stock</th><th>Mínimo</th></tr></thead>
                            <tbody>
                            <?php foreach ($stockLow as $row): ?>
                                <tr>
                                    <td><?= h($row['nombre_producto']) ?></td>
                                    <td><?= h($row['numero_talla'] . ' ' . $row['sistema_talla']) ?></td>
                                    <td><?= h($row['stock']) ?></td>
                                    <td><?= h($row['stock_minimo']) ?></td>
                                </tr>
                            <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                <?php endif; ?>
            <?php endif; ?>
        </article>
    </section>
<?php endif; ?>

<?php if (!is_gerente()): ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Inventario</p>
                <h2 class="section-title"><?= icon('alert', 'title-icon') ?> Alertas de stock bajo</h2>
            </div>
            <a class="btn btn-light" href="index.php?page=inventario&stock=bajo"><?= icon('inventario') ?> Ver inventario</a>
        </div>
        <?php if (!$stockLow): ?>
            <?php empty_state('No hay alertas de stock bajo.'); ?>
        <?php else: ?>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Producto</th><th>Talla</th><th>Stock</th><th>Mínimo</th><th>Estado</th></tr></thead>
                    <tbody>
                    <?php foreach ($stockLow as $row): ?>
                        <tr>
                            <td><?= h($row['nombre_producto']) ?></td>
                            <td><?= h($row['numero_talla'] . ' ' . $row['sistema_talla']) ?></td>
                            <td><?= h($row['stock']) ?></td>
                            <td><?= h($row['stock_minimo']) ?></td>
                            <td><?= badge('Bajo', 'warn') ?></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </section>
<?php endif; ?>
