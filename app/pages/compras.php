<?php
$mode = query_string('mode', 'historial');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $action = post_string('action');

    try {
        if ($action === 'create_purchase') {
            $providerId = post_required_int('id_proveedor', 'Proveedor');
            $items = $_POST['item'] ?? [];
            $qtys = $_POST['cantidad'] ?? [];
            $costs = $_POST['costo'] ?? [];
            if (!is_array($items) || !is_array($qtys) || !is_array($costs) || count($items) > 50) {
                throw new RuntimeException('Las líneas de compra no son válidas.');
            }
            assert_record_exists('proveedores', 'id_proveedor', $providerId, 'Proveedor');

            $validatedLines = [];
            $seen = [];
            foreach ($items as $index => $itemValue) {
                if ($itemValue === '') {
                    continue;
                }
                [$productId, $sizeId] = parse_item_reference($itemValue);
                $key = $productId . '|' . $sizeId;
                if (isset($seen[$key])) {
                    throw new RuntimeException('No repitas el mismo producto y talla en la compra.');
                }
                $seen[$key] = true;

                assert_record_exists('productos', 'id_producto', $productId, 'Producto');
                assert_record_exists('tallas', 'id_talla', $sizeId, 'Talla');
                $qty = validated_int($qtys[$index] ?? null, 'Cantidad', 1, 1000000);
                $cost = validated_decimal($costs[$index] ?? null, 'Costo', 0, 99999999.99);
                $validatedLines[] = [$productId, $sizeId, $qty, $cost];
            }

            if (!$validatedLines) {
                throw new RuntimeException('Agrega al menos un producto.');
            }

            db()->beginTransaction();
            execute_sql("INSERT INTO compras (id_proveedor) VALUES (?)", [$providerId]);
            $purchaseId = (int)db()->lastInsertId();

            foreach ($validatedLines as [$productId, $sizeId, $qty, $cost]) {
                execute_sql(
                    "INSERT INTO detalle_compra (id_compra, id_producto, id_talla, cantidad, costo_unitario, subtotal)
                     VALUES (?, ?, ?, ?, ?, ?)",
                    [$purchaseId, $productId, $sizeId, $qty, $cost, $qty * $cost]
                );
            }

            db()->commit();
            flash('Compra registrada.');
            redirect_to('compras', ['mode' => 'detalle', 'id' => $purchaseId]);
        }

        throw new RuntimeException('Acción no válida.');
    } catch (Throwable $e) {
        if (db()->inTransaction()) {
            db()->rollBack();
        }
        flash('No se pudo registrar la compra: ' . $e->getMessage(), 'error');
        redirect_to('compras', ['mode' => $mode]);
    }
}

$tabs = ['nueva' => 'Registrar compra', 'historial' => 'Historial'];
echo '<section class="tabs">';
foreach ($tabs as $key => $label) {
    echo '<a class="' . ($mode === $key ? 'active' : '') . '" href="index.php?page=compras&mode=' . h($key) . '">' . h($label) . '</a>';
}
echo '</section>';
?>

<?php if ($mode === 'nueva'): ?>
    <?php
    $providers = fetch_all("SELECT id_proveedor, nombre_empresa FROM proveedores ORDER BY nombre_empresa");
    $purchaseItems = fetch_all(
        "SELECT p.id_producto, t.id_talla, p.nombre_producto, p.precio_compra,
                m.nombre_marca, t.numero_talla, t.sistema_talla
         FROM productos p
         CROSS JOIN tallas t
         LEFT JOIN marcas m ON p.id_marca = m.id_marca
         ORDER BY p.nombre_producto, CAST(t.numero_talla AS DECIMAL(10,2))"
    );
    ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow">Compras</p>
                <h2>Registro de compra</h2>
            </div>
            <a class="btn btn-light" href="index.php?page=proveedores">Registrar proveedor</a>
        </div>
        <form method="post">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="create_purchase">
            <div class="form-grid">
                <label>Proveedor
                    <select name="id_proveedor" required>
                        <option value="">Seleccionar</option>
                        <?php foreach ($providers as $provider): ?>
                            <option value="<?= h($provider['id_proveedor']) ?>"><?= h($provider['nombre_empresa']) ?></option>
                        <?php endforeach; ?>
                    </select>
                </label>
            </div>

            <h3>Productos</h3>
            <div id="purchase-rows">
                <div class="purchase-row" data-row>
                    <label>Producto y talla
                        <select name="item[]" data-item-select required>
                            <option value="">Seleccionar</option>
                            <?php foreach ($purchaseItems as $item): ?>
                                <option value="<?= h($item['id_producto'] . '|' . $item['id_talla']) ?>" data-price="<?= h($item['precio_compra']) ?>">
                                    <?= h($item['nombre_producto'] . ' - ' . $item['nombre_marca'] . ' / talla ' . $item['numero_talla'] . ' ' . $item['sistema_talla']) ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </label>
                    <label>Cantidad
                        <input name="cantidad[]" type="number" min="1" max="1000000" value="1" data-qty required>
                    </label>
                    <label>Costo
                        <input name="costo[]" type="number" min="0" max="99999999.99" step="0.01" value="0" data-price data-autofill="1" required>
                    </label>
                    <div>
                        <span class="eyebrow">Subtotal</span>
                        <strong data-subtotal>$0.00</strong>
                    </div>
                    <button class="btn btn-danger" type="button" data-remove-row>Quitar</button>
                </div>
            </div>
            <div class="actions">
                <button class="btn btn-light" type="button" data-add-purchase-row>Agregar producto</button>
            </div>
            <div class="total-box">
                <span>Total</span>
                <strong data-purchase-total>$0.00</strong>
            </div>
            <div class="actions">
                <button class="btn btn-primary" type="submit">Confirmar compra</button>
                <a class="btn btn-light" href="index.php?page=compras">Cancelar</a>
            </div>
        </form>
    </section>

    <template id="purchase-row-template">
        <div class="purchase-row" data-row>
            <label>Producto y talla
                <select name="item[]" data-item-select required>
                    <option value="">Seleccionar</option>
                    <?php foreach ($purchaseItems as $item): ?>
                        <option value="<?= h($item['id_producto'] . '|' . $item['id_talla']) ?>" data-price="<?= h($item['precio_compra']) ?>">
                            <?= h($item['nombre_producto'] . ' - ' . $item['nombre_marca'] . ' / talla ' . $item['numero_talla'] . ' ' . $item['sistema_talla']) ?>
                        </option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Cantidad
                <input name="cantidad[]" type="number" min="1" max="1000000" value="1" data-qty required>
            </label>
            <label>Costo
                <input name="costo[]" type="number" min="0" max="99999999.99" step="0.01" value="0" data-price data-autofill="1" required>
            </label>
            <div>
                <span class="eyebrow">Subtotal</span>
                <strong data-subtotal>$0.00</strong>
            </div>
            <button class="btn btn-danger" type="button" data-remove-row>Quitar</button>
        </div>
    </template>

<?php elseif ($mode === 'detalle'): ?>
    <?php
    $purchaseId = (int)query_string('id', '0');
    $purchase = fetch_one(
        "SELECT c.*, p.nombre_empresa
         FROM compras c
         LEFT JOIN proveedores p ON c.id_proveedor = p.id_proveedor
         WHERE c.id_compra = ?",
        [$purchaseId]
    );
    $details = $purchase ? fetch_all(
        "SELECT dc.*, p.nombre_producto, t.numero_talla, t.sistema_talla
         FROM detalle_compra dc
         JOIN productos p ON dc.id_producto = p.id_producto
         JOIN tallas t ON dc.id_talla = t.id_talla
         WHERE dc.id_compra = ?",
        [$purchaseId]
    ) : [];
    ?>
    <section class="panel">
        <?php if (!$purchase): ?>
            <?php empty_state('Compra no encontrada.'); ?>
        <?php else: ?>
            <div class="panel-header">
                <div>
                    <p class="eyebrow">Detalle de compra</p>
                    <h2>Compra #<?= h($purchase['id_compra']) ?></h2>
                </div>
                <a class="btn btn-light" href="index.php?page=compras&mode=historial">Volver</a>
            </div>
            <p>
                Fecha: <strong><?= h(date_short($purchase['fecha_compra'])) ?></strong><br>
                Proveedor: <strong><?= h($purchase['nombre_empresa']) ?></strong>
            </p>
            <div class="table-wrap">
                <table>
                    <thead><tr><th>Producto</th><th>Talla</th><th>Cantidad</th><th>Costo</th><th>Subtotal</th></tr></thead>
                    <tbody>
                    <?php foreach ($details as $detail): ?>
                        <tr>
                            <td><?= h($detail['nombre_producto']) ?></td>
                            <td><?= h($detail['numero_talla'] . ' ' . $detail['sistema_talla']) ?></td>
                            <td><?= h($detail['cantidad']) ?></td>
                            <td><?= money($detail['costo_unitario']) ?></td>
                            <td><?= money($detail['subtotal']) ?></td>
                        </tr>
                    <?php endforeach; ?>
                    </tbody>
                </table>
            </div>
            <div class="total-box">
                <span>Total</span>
                <strong><?= money($purchase['total_compra']) ?></strong>
            </div>
        <?php endif; ?>
    </section>

<?php else: ?>
    <?php
    $from = query_date('from');
    $to = query_date('to');
    $provider = query_string('provider');
    $where = [];
    $params = [];
    if ($from !== '') {
        $where[] = 'DATE(c.fecha_compra) >= ?';
        $params[] = $from;
    }
    if ($to !== '') {
        $where[] = 'DATE(c.fecha_compra) <= ?';
        $params[] = $to;
    }
    if ($provider !== '') {
        $where[] = 'p.nombre_empresa LIKE ?';
        $params[] = '%' . $provider . '%';
    }
    $whereSql = $where ? 'WHERE ' . implode(' AND ', $where) : '';
    $purchases = fetch_all(
        "SELECT c.id_compra, c.fecha_compra, c.total_compra, p.nombre_empresa
         FROM compras c
         LEFT JOIN proveedores p ON c.id_proveedor = p.id_proveedor
         $whereSql
         ORDER BY c.fecha_compra DESC
         LIMIT 100",
        $params
    );
    ?>
    <section class="toolbar">
        <div>
            <p class="eyebrow">Compras</p>
            <h2>Historial de compras</h2>
        </div>
        <form class="actions" method="get">
            <input type="hidden" name="page" value="compras">
            <input type="hidden" name="mode" value="historial">
            <input name="from" type="date" value="<?= h($from) ?>">
            <input name="to" type="date" value="<?= h($to) ?>">
            <input name="provider" value="<?= h($provider) ?>" placeholder="Proveedor">
            <button class="btn btn-light" type="submit">Filtrar</button>
            <a class="btn btn-primary" href="index.php?page=compras&mode=nueva">Registrar compra</a>
        </form>
    </section>
    <section class="panel">
        <div class="table-wrap">
            <table>
                <thead><tr><th>Folio</th><th>Fecha</th><th>Proveedor</th><th>Total</th><th></th></tr></thead>
                <tbody>
                <?php foreach ($purchases as $purchase): ?>
                    <tr>
                        <td>#<?= h($purchase['id_compra']) ?></td>
                        <td><?= h(date_short($purchase['fecha_compra'])) ?></td>
                        <td><?= h($purchase['nombre_empresa']) ?></td>
                        <td><?= money($purchase['total_compra']) ?></td>
                        <td><a class="btn btn-sm" href="index.php?page=compras&mode=detalle&id=<?= h($purchase['id_compra']) ?>">Detalle</a></td>
                    </tr>
                <?php endforeach; ?>
                </tbody>
            </table>
        </div>
        <?php if (!$purchases): ?>
            <?php empty_state('No se encontraron compras.'); ?>
        <?php endif; ?>
    </section>
<?php endif; ?>
