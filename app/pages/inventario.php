<?php
$canAdjust = is_admin() || is_almacenista();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $canAdjust) {
    try {
        $idInventario = post_required_int('id_inventario', 'Registro de inventario');
        $nuevoStock = post_required_int('stock', 'Stock', 0, 1000000);
        $nuevoMinimo = post_required_int('stock_minimo', 'Stock mínimo', 0, 1000000);

        $current = fetch_one("SELECT * FROM inventario WHERE id_inventario = ?", [$idInventario]);
        if (!$current) {
            throw new RuntimeException('Registro de inventario no encontrado.');
        }

        db()->beginTransaction();
        execute_sql("UPDATE inventario SET stock = ?, stock_minimo = ? WHERE id_inventario = ?", [$nuevoStock, $nuevoMinimo, $idInventario]);
        if ((int)$current['stock'] !== $nuevoStock) {
            execute_sql(
                "INSERT INTO auditoria_inventario
                   (id_producto, id_talla, stock_anterior, stock_nuevo, tipo_movimiento, usuario_modificacion)
                 VALUES (?, ?, ?, ?, 'AJUSTE', ?)",
                [$current['id_producto'], $current['id_talla'], $current['stock'], $nuevoStock, current_user()['usuario']]
            );
        }
        db()->commit();
        flash('Inventario actualizado.');
    } catch (Throwable $e) {
        if (db()->inTransaction()) {
            db()->rollBack();
        }
        flash('No se pudo ajustar el inventario: ' . $e->getMessage(), 'error');
    }

    redirect_to('inventario');
}

$search = query_string('q');
$onlyLow = query_string('stock') === 'bajo';
$categoryId = query_string('categoria');
$where = [];
$params = [];
$categories = fetch_all(
    "SELECT c.id_categoria, c.nombre_categoria,
            COUNT(i.id_inventario) total,
            COALESCE(SUM(i.stock <= i.stock_minimo),0) bajo
     FROM categorias c
     LEFT JOIN productos p ON c.id_categoria = p.id_categoria
     LEFT JOIN inventario i ON p.id_producto = i.id_producto
     GROUP BY c.id_categoria, c.nombre_categoria
     ORDER BY c.nombre_categoria"
);
$totalInventory = (int)(fetch_one("SELECT COUNT(*) total FROM inventario")['total'] ?? 0);
$lowInventory = (int)(fetch_one("SELECT COUNT(*) total FROM inventario WHERE stock <= stock_minimo")['total'] ?? 0);

if ($search !== '') {
    $where[] = "(p.nombre_producto LIKE ? OR t.numero_talla LIKE ? OR m.nombre_marca LIKE ?)";
    $like = '%' . $search . '%';
    $params = [$like, $like, $like];
}

if ($onlyLow) {
    $where[] = "i.stock <= i.stock_minimo";
}

if ($categoryId !== '') {
    $where[] = "p.id_categoria = ?";
    $params[] = (int)$categoryId;
}

$whereSql = $where ? 'WHERE ' . implode(' AND ', $where) : '';
$rows = fetch_all(
    "SELECT i.id_inventario, i.id_producto, i.id_talla, i.stock, i.stock_minimo, i.ultima_actualizacion,
            p.nombre_producto, p.color, p.genero, p.imagen, m.nombre_marca,
            t.numero_talla, t.sistema_talla
     FROM inventario i
     JOIN productos p ON i.id_producto = p.id_producto
     LEFT JOIN marcas m ON p.id_marca = m.id_marca
     JOIN tallas t ON i.id_talla = t.id_talla
     $whereSql
     ORDER BY p.nombre_producto, CAST(t.numero_talla AS DECIMAL(10,2))",
    $params
);

function inventory_category_url(?string $categoryId, string $search, bool $onlyLow): string
{
    $params = ['page' => 'inventario'];
    if ($search !== '') {
        $params['q'] = $search;
    }
    if ($onlyLow) {
        $params['stock'] = 'bajo';
    }
    if ($categoryId !== null && $categoryId !== '') {
        $params['categoria'] = $categoryId;
    }
    return 'index.php?' . http_build_query($params);
}
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Inventario</p>
        <h2 class="section-title"><?= icon('inventario', 'title-icon') ?> <?= $canAdjust ? 'Gestión de inventario' : 'Consultar inventario' ?></h2>
    </div>
    <form class="actions" method="get">
        <input type="hidden" name="page" value="inventario">
        <?php if ($categoryId !== ''): ?>
            <input type="hidden" name="categoria" value="<?= h($categoryId) ?>">
        <?php endif; ?>
        <input name="q" value="<?= h($search) ?>" placeholder="Producto, marca o talla">
        <label class="chip">
            <input type="checkbox" name="stock" value="bajo"<?= checked($onlyLow) ?>>
            Stock bajo <span class="filter-count"><?= h((string)$lowInventory) ?></span>
        </label>
        <button class="btn btn-light" type="submit"><?= icon('filter') ?> Filtrar</button>
        <a class="btn btn-light" href="index.php?page=inventario"><?= icon('clear') ?> Limpiar</a>
    </form>
</section>

<section class="tabs category-filter">
    <a class="<?= $categoryId === '' ? 'active' : '' ?>" href="<?= h(inventory_category_url(null, $search, $onlyLow)) ?>">
        Todas <span class="filter-count"><?= h((string)($onlyLow ? $lowInventory : $totalInventory)) ?></span>
    </a>
    <?php foreach ($categories as $category): ?>
        <a class="<?= $categoryId === (string)$category['id_categoria'] ? 'active' : '' ?>" href="<?= h(inventory_category_url((string)$category['id_categoria'], $search, $onlyLow)) ?>">
            <?= h($category['nombre_categoria']) ?>
            <span class="filter-count"><?= h((string)($onlyLow ? $category['bajo'] : $category['total'])) ?></span>
        </a>
    <?php endforeach; ?>
</section>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Imagen</th><th>Producto</th><th>Marca</th><th>Talla</th><th>Género</th><th>Stock</th><th>Mínimo</th><th>Estado</th><th>Actualizado</th><th></th>
                </tr>
            </thead>
            <tbody>
            <?php foreach ($rows as $row): ?>
                <tr>
                    <td><?= product_image($row['imagen'], $row['nombre_producto']) ?></td>
                    <td><?= h($row['nombre_producto']) ?><br><small><?= h($row['color']) ?></small></td>
                    <td><?= h($row['nombre_marca']) ?></td>
                    <td><?= h($row['numero_talla'] . ' ' . $row['sistema_talla']) ?></td>
                    <td><?= h($row['genero']) ?></td>
                    <td><?= h($row['stock']) ?></td>
                    <td><?= h($row['stock_minimo']) ?></td>
                    <td><?= ((int)$row['stock'] <= (int)$row['stock_minimo']) ? badge('Bajo', 'warn') : badge('Normal', 'ok') ?></td>
                    <td><?= h(date_short($row['ultima_actualizacion'])) ?></td>
                    <td>
                        <?php if ($canAdjust): ?>
                            <form method="post" class="actions">
                                <?= csrf_field() ?>
                                <input type="hidden" name="id_inventario" value="<?= h($row['id_inventario']) ?>">
                                <input name="stock" type="number" min="0" max="1000000" required value="<?= h($row['stock']) ?>" aria-label="Stock">
                                <input name="stock_minimo" type="number" min="0" max="1000000" required value="<?= h($row['stock_minimo']) ?>" aria-label="Mínimo">
                                <button class="btn btn-sm btn-primary" type="submit"><?= icon('save') ?> Guardar</button>
                            </form>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$rows): ?>
        <?php empty_state($onlyLow ? 'No hay productos con stock bajo para estos filtros.' : 'No se encontraron registros de inventario.'); ?>
    <?php endif; ?>
</section>
