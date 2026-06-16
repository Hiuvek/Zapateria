<?php
$mode = query_string('mode', 'historial');
$employeeFilter = is_vendedor() ? (int)current_user()['id_empleado'] : null;

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');

    try {
        if ($action === 'create_sale') {
            $cliente = post_optional_int('id_cliente', 'Cliente');
            $items = $_POST['item'] ?? [];
            $qtys = $_POST['cantidad'] ?? [];
            if (!is_array($items) || !is_array($qtys) || count($items) > 50) {
                throw new RuntimeException('Las líneas de venta no son válidas.');
            }
            if ($cliente !== null) {
                assert_record_exists('clientes', 'id_cliente', $cliente, 'Cliente');
            }

            $validatedLines = [];
            $seen = [];
            foreach ($items as $index => $itemValue) {
                if ($itemValue === '') {
                    continue;
                }
                [$productId, $sizeId] = parse_item_reference($itemValue);
                $key = $productId . '|' . $sizeId;
                if (isset($seen[$key])) {
                    throw new RuntimeException('No repitas el mismo producto y talla en la venta.');
                }
                $seen[$key] = true;

                $qty = validated_int($qtys[$index] ?? null, 'Cantidad', 1, 1000000);
                $item = fetch_one(
                    "SELECT p.nombre_producto, p.precio_venta, i.stock
                     FROM inventario i
                     JOIN productos p ON i.id_producto = p.id_producto
                     WHERE i.id_producto = ? AND i.id_talla = ?
                     LIMIT 1",
                    [$productId, $sizeId]
                );
                if (!$item) {
                    throw new RuntimeException('El producto y talla seleccionados no existen en inventario.');
                }
                if ($qty > (int)$item['stock']) {
                    throw new RuntimeException('Stock insuficiente para ' . $item['nombre_producto'] . '.');
                }
                $price = validated_decimal($item['precio_venta'], 'Precio de venta', 0, 99999999.99);
                $validatedLines[] = [$productId, $sizeId, $qty, $price];
            }

            if (!$validatedLines) {
                throw new RuntimeException('Agrega al menos un producto.');
            }

            db()->beginTransaction();
            execute_sql("INSERT INTO ventas (id_empleado, id_cliente) VALUES (?, ?)", [(int)current_user()['id_empleado'], $cliente ?: null]);
            $saleId = (int)db()->lastInsertId();

            foreach ($validatedLines as [$productId, $sizeId, $qty, $price]) {
                execute_sql(
                    "INSERT INTO detalle_venta (id_venta, id_producto, id_talla, cantidad, precio_unitario, subtotal)
                     VALUES (?, ?, ?, ?, ?, ?)",
                    [$saleId, $productId, $sizeId, $qty, $price, $qty * $price]
                );
            }

            db()->commit();
            flash('Venta registrada.');
            redirect_to('ventas', ['mode' => 'ticket', 'id' => $saleId]);
        }

        if ($action === 'create_return') {
            $saleId = post_required_int('id_venta', 'Venta');
            $selectedLines = $_POST['return_lines'] ?? [];
            $reason = post_required_text('motivo', 'Motivo', 255);

            if (!is_array($selectedLines) || count($selectedLines) < 1) {
                throw new RuntimeException('Selecciona al menos un producto de la venta para devolver.');
            }
            if (count($selectedLines) > 30) {
                throw new RuntimeException('No se pueden procesar mas de 30 lineas en una devolucion.');
            }

            $validatedLines = [];
            $seenReturnLines = [];
            foreach ($selectedLines as $lineValue) {
                [$productId, $sizeId] = parse_item_reference((string)$lineValue);
                $key = $productId . '|' . $sizeId;
                if (isset($seenReturnLines[$key])) {
                    throw new RuntimeException('No repitas el mismo producto en la devolucion.');
                }
                $seenReturnLines[$key] = true;
                $validatedLines[] = [$productId, $sizeId];
            }
            $ownershipSql = $employeeFilter ? ' AND v.id_empleado = ?' : '';
            $returnRows = [];
            foreach ($validatedLines as [$productId, $sizeId]) {
                $params = $employeeFilter
                    ? [$saleId, $productId, $sizeId, $employeeFilter]
                    : [$saleId, $productId, $sizeId];
                $soldLine = fetch_one(
                    "SELECT dv.cantidad vendida, p.nombre_producto,
                            COALESCE((SELECT SUM(d.cantidad)
                                      FROM devoluciones d
                                      WHERE d.id_venta = dv.id_venta
                                        AND d.id_producto = dv.id_producto
                                        AND d.id_talla = dv.id_talla), 0) devuelta
                     FROM detalle_venta dv
                     JOIN ventas v ON dv.id_venta = v.id_venta
                     JOIN productos p ON dv.id_producto = p.id_producto
                     WHERE dv.id_venta = ? AND dv.id_producto = ? AND dv.id_talla = ? $ownershipSql
                     LIMIT 1",
                    $params
                );
                if (!$soldLine) {
                    throw new RuntimeException('Uno de los productos no corresponde a una venta permitida.');
                }

                $quantity = (int)$soldLine['vendida'] - (int)$soldLine['devuelta'];
                if ($quantity <= 0) {
                    throw new RuntimeException($soldLine['nombre_producto'] . ' ya fue devuelto completo.');
                }
                $returnRows[] = [$productId, $sizeId, $quantity];
            }
            db()->beginTransaction();
            foreach ($returnRows as [$productId, $sizeId, $quantity]) {
                execute_sql(
                    "INSERT INTO devoluciones (id_venta, id_producto, id_talla, cantidad, motivo, id_empleado)
                     VALUES (?, ?, ?, ?, ?, ?)",
                    [$saleId, $productId, $sizeId, $quantity, $reason, (int)current_user()['id_empleado']]
                );
            }
            db()->commit();
            flash(count($returnRows) === 1 ? 'Devolucion registrada.' : 'Devoluciones registradas.');
            redirect_to('ventas', ['mode' => 'devoluciones', 'id_venta' => $saleId]);
        }

        throw new RuntimeException('Acción no válida.');
    } catch (Throwable $e) {
        if (db()->inTransaction()) {
            db()->rollBack();
        }
        flash('No se pudo completar la operación: ' . $e->getMessage(), 'error');
        $redirectParams = ['mode' => $mode];
        if ($action === 'create_return') {
            $postedSaleId = post_int('id_venta');
            if ($postedSaleId) {
                $redirectParams['id_venta'] = $postedSaleId;
            }
        }
        redirect_to('ventas', $redirectParams);
    }
}

function venta_tabs(string $mode): void
{
    $tabs = [
        'nueva' => 'Nueva venta',
        'historial' => 'Historial',
        'devoluciones' => 'Devoluciones',
    ];
    echo '<section class="tabs">';
    foreach ($tabs as $key => $label) {
        echo '<a class="' . ($mode === $key ? 'active' : '') . '" href="index.php?page=ventas&mode=' . h($key) . '">' . h($label) . '</a>';
    }
    echo '</section>';
}

venta_tabs($mode);
?>

<?php if ($mode === 'nueva'): ?>
    <?php
    $customers = fetch_all("SELECT id_cliente, CONCAT(nombre,' ',apellido) nombre FROM clientes ORDER BY nombre, apellido");
    $saleItems = fetch_all(
        "SELECT p.id_producto, t.id_talla, p.nombre_producto, p.precio_venta, m.nombre_marca,
                t.numero_talla, t.sistema_talla, i.stock
         FROM inventario i
         JOIN productos p ON i.id_producto = p.id_producto
         JOIN tallas t ON i.id_talla = t.id_talla
         LEFT JOIN marcas m ON p.id_marca = m.id_marca
         WHERE i.stock > 0
         ORDER BY p.nombre_producto, CAST(t.numero_talla AS DECIMAL(10,2))"
    );
    ?>
    <section class="panel sale-form-panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Ventas</p>
                <h2>Nueva venta</h2>
            </div>
            <a class="btn btn-light" href="index.php?page=clientes"><?= icon('clientes') ?> Registrar cliente</a>
        </div>
        <form method="post" class="sale-form">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="create_sale">
            <div class="form-grid">
                <label>Cliente
                    <select name="id_cliente">
                        <option value="">Venta anónima</option>
                        <?php foreach ($customers as $customer): ?>
                            <option value="<?= h($customer['id_cliente']) ?>"><?= h($customer['nombre']) ?></option>
                        <?php endforeach; ?>
                    </select>
                </label>
            </div>

            <div class="sale-products-header">
                <div>
                    <p class="eyebrow">Detalle</p>
                    <h3>Productos</h3>
                </div>
                <button class="btn btn-light" type="button" data-add-sale-row><?= icon('plus') ?> Agregar producto</button>
            </div>
            <div id="sale-rows">
                <div class="sale-row" data-row>
                    <label>Producto y talla
                        <select name="item[]" data-item-select required>
                            <option value="">Seleccionar</option>
                            <?php foreach ($saleItems as $item): ?>
                                <option value="<?= h($item['id_producto'] . '|' . $item['id_talla']) ?>" data-price="<?= h($item['precio_venta']) ?>">
                                    <?= h($item['nombre_producto'] . ' - ' . $item['nombre_marca'] . ' / talla ' . $item['numero_talla'] . ' ' . $item['sistema_talla'] . ' / stock ' . $item['stock']) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </label>
                    <label>Cantidad
                        <input name="cantidad[]" type="number" min="1" max="1000000" value="1" data-qty required>
                    </label>
                    <label>Precio
                        <input name="precio[]" type="number" min="0" max="99999999.99" step="0.01" value="0" data-price data-autofill="1" readonly required>
                    </label>
                    <div>
                        <span class="eyebrow">Subtotal</span>
                        <strong data-subtotal>$0.00</strong>
                    </div>
                    <button class="btn btn-danger btn-sm row-remove" type="button" data-remove-row><?= icon('clear') ?> Quitar</button>
                </div>
            </div>
            <div class="sale-submit-bar">
                <a class="btn btn-light" href="index.php?page=ventas"><?= icon('clear') ?> Cancelar</a>
                <div class="sale-submit-summary">
                    <div class="total-box total-box-compact">
                        <span>Total</span>
                        <strong data-sale-total>$0.00</strong>
                    </div>
                    <button class="btn btn-primary" type="submit"><?= icon('save') ?> Confirmar venta</button>
                </div>
            </div>
        </form>
    </section>

    <template id="sale-row-template">
        <div class="sale-row" data-row>
            <label>Producto y talla
                <select name="item[]" data-item-select required>
                    <option value="">Seleccionar</option>
                    <?php foreach ($saleItems as $item): ?>
                        <option value="<?= h($item['id_producto'] . '|' . $item['id_talla']) ?>" data-price="<?= h($item['precio_venta']) ?>">
                            <?= h($item['nombre_producto'] . ' - ' . $item['nombre_marca'] . ' / talla ' . $item['numero_talla'] . ' ' . $item['sistema_talla'] . ' / stock ' . $item['stock']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Cantidad
                <input name="cantidad[]" type="number" min="1" max="1000000" value="1" data-qty required>
            </label>
            <label>Precio
                <input name="precio[]" type="number" min="0" max="99999999.99" step="0.01" value="0" data-price data-autofill="1" readonly required>
            </label>
            <div>
                <span class="eyebrow">Subtotal</span>
                <strong data-subtotal>$0.00</strong>
            </div>
            <button class="btn btn-danger btn-sm row-remove" type="button" data-remove-row><?= icon('clear') ?> Quitar</button>
        </div>
    </template>

<?php elseif ($mode === 'detalle' || $mode === 'ticket'): ?>
    <?php
    $saleId = (int)query_string('id', '0');
    $saleWhere = $employeeFilter ? ' AND v.id_empleado = ?' : '';
    $saleParams = $employeeFilter ? [$saleId, $employeeFilter] : [$saleId];
    $sale = fetch_one(
        "SELECT v.*, CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') empleado,
                IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') cliente
         FROM ventas v
         JOIN empleados e ON v.id_empleado = e.id_empleado
         JOIN roles r ON e.id_rol = r.id_rol
         LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
         WHERE v.id_venta = ? $saleWhere",
        $saleParams
    );
    $details = $sale ? fetch_all(
        "SELECT dv.*, p.nombre_producto, t.numero_talla, t.sistema_talla
         FROM detalle_venta dv
         JOIN productos p ON dv.id_producto = p.id_producto
         JOIN tallas t ON dv.id_talla = t.id_talla
         WHERE dv.id_venta = ?",
        [$saleId]
    ) : [];
    ?>
    <section class="panel">
        <?php if (!$sale): ?>
            <?php empty_state('Venta no encontrada.'); ?>
        <?php else: ?>
            <div class="<?= $mode === 'ticket' ? 'print-area' : '' ?>">
                <div class="panel-header">
                    <div>
                        <p class="eyebrow"><?= $mode === 'ticket' ? 'Ticket' : 'Detalle de venta' ?></p>
                        <h2>Venta #<?= h($sale['id_venta']) ?></h2>
                    </div>
                    <div class="actions">
                        <a class="btn btn-light" href="index.php?page=ventas&mode=historial">Volver</a>
                        <a class="btn btn-primary" href="index.php?page=ventas&mode=ticket&id=<?= h($sale['id_venta']) ?>">Ticket</a>
                        <button class="btn btn-light" type="button" onclick="window.print()">Imprimir</button>
                    </div>
                </div>
                <p>
                    Fecha: <strong><?= h(date_short($sale['fecha_venta'])) ?></strong><br>
                    Cliente: <strong><?= h($sale['cliente']) ?></strong><br>
                    Vendedor: <strong><?= h($sale['empleado']) ?></strong>
                </p>
                <div class="table-wrap">
                    <table>
                        <thead><tr><th>Producto</th><th>Talla</th><th>Cantidad</th><th>Precio</th><th>Subtotal</th></tr></thead>
                        <tbody>
                        <?php foreach ($details as $detail): ?>
                            <tr>
                                <td><?= h($detail['nombre_producto']) ?></td>
                                <td><?= h($detail['numero_talla'] . ' ' . $detail['sistema_talla']) ?></td>
                                <td><?= h($detail['cantidad']) ?></td>
                                <td><?= money($detail['precio_unitario']) ?></td>
                                <td><?= money($detail['subtotal']) ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div class="total-box">
                    <span>Total</span>
                    <strong><?= money($sale['total_venta']) ?></strong>
                </div>
            </div>
        <?php endif; ?>
    </section>

<?php elseif ($mode === 'devoluciones'): ?>
    <?php
    $saleId = (int)query_string('id_venta', '0');
    $sale = $saleId ? fetch_one(
        "SELECT v.id_venta, v.fecha_venta, v.total_venta,
                IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') cliente,
                CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') empleado
         FROM ventas v
         JOIN empleados e ON v.id_empleado = e.id_empleado
         JOIN roles r ON e.id_rol = r.id_rol
         LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
         WHERE v.id_venta = ?" . ($employeeFilter ? " AND v.id_empleado = ?" : ""),
        $employeeFilter ? [$saleId, $employeeFilter] : [$saleId]
    ) : null;
    $lines = $sale ? fetch_all(
        "SELECT dv.id_producto, dv.id_talla, dv.cantidad vendida,
                COALESCE(SUM(d.cantidad), 0) devuelta,
                dv.cantidad - COALESCE(SUM(d.cantidad), 0) pendiente,
                p.nombre_producto, t.numero_talla, t.sistema_talla
         FROM detalle_venta dv
         JOIN productos p ON dv.id_producto = p.id_producto
         JOIN tallas t ON dv.id_talla = t.id_talla
         LEFT JOIN devoluciones d ON d.id_venta = dv.id_venta
            AND d.id_producto = dv.id_producto
            AND d.id_talla = dv.id_talla
         WHERE dv.id_venta = ?
         GROUP BY dv.id_producto, dv.id_talla, dv.cantidad, p.nombre_producto, t.numero_talla, t.sistema_talla
         ORDER BY p.nombre_producto, CAST(t.numero_talla AS DECIMAL(10,2))",
        [$saleId]
    ) : [];
    $recentWhere = $employeeFilter ? 'WHERE v.id_empleado = ?' : '';
    $recentSales = fetch_all(
        "SELECT v.id_venta, v.fecha_venta, v.total_venta,
                IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') cliente,
                CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') empleado,
                (SELECT COALESCE(SUM(dv.cantidad),0) FROM detalle_venta dv WHERE dv.id_venta = v.id_venta) piezas,
                (SELECT COALESCE(SUM(d.cantidad),0) FROM devoluciones d WHERE d.id_venta = v.id_venta) devueltas
         FROM ventas v
         JOIN empleados e ON v.id_empleado = e.id_empleado
         JOIN roles r ON e.id_rol = r.id_rol
         LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
         $recentWhere
         HAVING piezas > devueltas
         ORDER BY v.fecha_venta DESC
         LIMIT 12",
        $employeeFilter ? [$employeeFilter] : []
    );
    $returns = fetch_all(
        "SELECT d.*, p.nombre_producto, t.numero_talla, t.sistema_talla, CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') empleado
         FROM devoluciones d
         JOIN productos p ON d.id_producto = p.id_producto
         JOIN tallas t ON d.id_talla = t.id_talla
         JOIN empleados e ON d.id_empleado = e.id_empleado
         JOIN roles r ON e.id_rol = r.id_rol
         " . ($employeeFilter ? "WHERE d.id_empleado = ?" : "") . "
         ORDER BY d.fecha_devolucion DESC
         LIMIT 30",
        $employeeFilter ? [$employeeFilter] : []
    );
    ?>
    <?php if ($saleId): ?>
    <section class="panel">
        <?php if (!$sale): ?>
            <?php empty_state('No se encontro esta venta o no tienes permiso para verla.'); ?>
        <?php elseif (!$lines): ?>
            <?php empty_state('La venta no tiene productos registrados.'); ?>
        <?php else: ?>
            <div class="panel-header">
                <div>
                    <p class="eyebrow">Venta #<?= h($sale['id_venta']) ?></p>
                    <h2><?= h($sale['cliente']) ?></h2>
                </div>
                <div class="actions">
                    <span class="badge badge-neutral"><?= h(date_short($sale['fecha_venta'])) ?></span>
                    <span class="badge badge-neutral"><?= money($sale['total_venta']) ?></span>
                </div>
            </div>
            <p>Vendedor: <strong><?= h($sale['empleado']) ?></strong></p>
            <?php $hasPendingReturn = false; ?>
            <form class="form-stack" method="post">
                <?= csrf_field() ?>
                <input type="hidden" name="action" value="create_return">
                <input type="hidden" name="id_venta" value="<?= h($saleId) ?>">
                <div class="table-wrap">
                    <table>
                        <thead><tr><th>Devolver</th><th>Producto</th><th>Talla</th><th>Vendido</th><th>Devuelto</th><th>Se devolvera</th><th>Estado</th></tr></thead>
                        <tbody>
                        <?php foreach ($lines as $line): ?>
                            <?php
                            $pending = max(0, (int)$line['pendiente']);
                            $hasPendingReturn = $hasPendingReturn || $pending > 0;
                            ?>
                            <tr>
                                <td>
                                    <input type="checkbox" name="return_lines[]" value="<?= h($line['id_producto'] . '|' . $line['id_talla']) ?>"<?= $pending <= 0 ? ' disabled' : '' ?>>
                                </td>
                                <td><?= h($line['nombre_producto']) ?></td>
                                <td><?= h($line['numero_talla'] . ' ' . $line['sistema_talla']) ?></td>
                                <td><?= h($line['vendida']) ?></td>
                                <td><?= h($line['devuelta']) ?></td>
                                <td><strong><?= h((string)$pending) ?></strong></td>
                                <td><?= $pending > 0 ? badge('Pendiente', 'warn') : badge('Devuelta', 'ok') ?></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <label>Motivo
                    <input name="motivo" maxlength="255" placeholder="Ej. Cambio por talla incorrecta" required>
                </label>
                <button class="btn btn-primary" type="submit"<?= $hasPendingReturn ? '' : ' disabled' ?>>Registrar devolucion</button>
            </form>
            <?php if (!$hasPendingReturn): ?>
                <?php empty_state('Esta venta ya fue devuelta completa.'); ?>
            <?php endif; ?>
        <?php endif; ?>
    </section>
    <?php endif; ?>

    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Devoluciones</p>
                <h2>Seleccionar venta</h2>
            </div>
        </div>
        <form class="form-grid" method="get">
            <input type="hidden" name="page" value="ventas">
            <input type="hidden" name="mode" value="devoluciones">
            <label>Folio de venta
                <input name="id_venta" type="number" min="1" value="<?= h((string)$saleId) ?>" required>
            </label>
            <button class="btn btn-light" type="submit">Buscar venta</button>
        </form>

        <?php if ($recentSales): ?>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Folio</th><th>Fecha</th><th>Cliente</th><th>Vendedor</th><th>Total</th><th>Pendiente</th><th></th></tr></thead>
                    <tbody>
                    <?php foreach ($recentSales as $recent): ?>
                        <?php $pendingPieces = max(0, (int)$recent['piezas'] - (int)$recent['devueltas']); ?>
                        <tr>
                            <td>#<?= h($recent['id_venta']) ?></td>
                            <td><?= h(date_short($recent['fecha_venta'])) ?></td>
                            <td><?= h($recent['cliente']) ?></td>
                            <td><?= h($recent['empleado']) ?></td>
                            <td><?= money($recent['total_venta']) ?></td>
                            <td><?= h((string)$pendingPieces) ?> pieza<?= $pendingPieces === 1 ? '' : 's' ?></td>
                            <td><a class="btn btn-sm" href="index.php?page=ventas&mode=devoluciones&id_venta=<?= h($recent['id_venta']) ?>">Revisar</a></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
        <?php endif; ?>
    </section>

    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Historial</p>
                <h2>Últimas devoluciones</h2>
            </div>
        </div>
        <div class="table-wrap">
            <table>
                <thead><tr><th>Venta</th><th>Producto</th><th>Talla</th><th>Cantidad</th><th>Motivo</th><th>Empleado</th><th>Fecha</th></tr></thead>
                <tbody>
                <?php foreach ($returns as $return): ?>
                    <tr>
                        <td>#<?= h($return['id_venta']) ?></td>
                        <td><?= h($return['nombre_producto']) ?></td>
                        <td><?= h($return['numero_talla'] . ' ' . $return['sistema_talla']) ?></td>
                        <td><?= h($return['cantidad']) ?></td>
                        <td><?= h($return['motivo']) ?></td>
                        <td><?= h($return['empleado']) ?></td>
                        <td><?= h(date_short($return['fecha_devolucion'])) ?></td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
        <?php if (!$returns): ?>
            <?php empty_state('No hay devoluciones registradas.'); ?>
        <?php endif; ?>
    </section>

<?php else: ?>
    <?php
    $from = query_date('from');
    $to = query_date('to');
    $where = [];
    $params = [];
    if ($employeeFilter) {
        $where[] = 'v.id_empleado = ?';
        $params[] = $employeeFilter;
    }
    if ($from !== '') {
        $where[] = 'DATE(v.fecha_venta) >= ?';
        $params[] = $from;
    }
    if ($to !== '') {
        $where[] = 'DATE(v.fecha_venta) <= ?';
        $params[] = $to;
    }
    $whereSql = $where ? 'WHERE ' . implode(' AND ', $where) : '';
    $sales = fetch_all(
        "SELECT v.id_venta, v.fecha_venta, v.total_venta,
                CONCAT(e.nombre,' ',e.apellido,' (',r.nombre_rol,')') empleado,
                IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') cliente
         FROM ventas v
         JOIN empleados e ON v.id_empleado = e.id_empleado
         JOIN roles r ON e.id_rol = r.id_rol
         LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
         $whereSql
         ORDER BY v.fecha_venta DESC
         LIMIT 100",
        $params
    );
    ?>
    <section class="toolbar">
        <div>
            <p class="eyebrow">Ventas</p>
            <h2>Historial de ventas</h2>
        </div>
        <form class="actions" method="get">
            <input type="hidden" name="page" value="ventas">
            <input type="hidden" name="mode" value="historial">
            <input name="from" type="date" value="<?= h($from) ?>">
            <input name="to" type="date" value="<?= h($to) ?>">
            <button class="btn btn-light" type="submit">Filtrar</button>
            <a class="btn btn-primary" href="index.php?page=ventas&mode=nueva">Nueva venta</a>
        </form>
    </section>
    <section class="panel">
        <div class="table-wrap">
            <table>
                <thead><tr><th>Folio</th><th>Fecha</th><th>Cliente</th><th>Empleado</th><th>Total</th><th></th></tr></thead>
                <tbody>
                <?php foreach ($sales as $sale): ?>
                    <tr>
                        <td>#<?= h($sale['id_venta']) ?></td>
                        <td><?= h(date_short($sale['fecha_venta'])) ?></td>
                        <td><?= h($sale['cliente']) ?></td>
                        <td><?= h($sale['empleado']) ?></td>
                        <td><?= money($sale['total_venta']) ?></td>
                        <td class="actions">
                            <a class="btn btn-sm" href="index.php?page=ventas&mode=detalle&id=<?= h($sale['id_venta']) ?>">Detalle</a>
                            <a class="btn btn-sm" href="index.php?page=ventas&mode=ticket&id=<?= h($sale['id_venta']) ?>">Ticket</a>
                        </td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
        <?php if (!$sales): ?>
            <?php empty_state('No se encontraron ventas.'); ?>
        <?php endif; ?>
    </section>
<?php endif; ?>
