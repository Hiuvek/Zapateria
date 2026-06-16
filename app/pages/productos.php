<?php
$canManageProducts = is_admin() || is_almacenista();

if ($_SERVER['REQUEST_METHOD'] === 'POST' && $canManageProducts) {
    $action = post_string('action');

    try {
        if ($action === 'save') {
            $id = post_optional_int('id_producto', 'Producto');
            $categoryId = post_required_int('id_categoria', 'Categoria');
            $brandId = post_required_int('id_marca', 'Marca');
            $providerId = post_required_int('id_proveedor', 'Proveedor');
            $gender = assert_choice(post_required_text('genero', 'Genero', 20), ['Hombre', 'Mujer', 'Unisex', 'Niño', 'Niña'], 'Genero');

            assert_record_exists('categorias', 'id_categoria', $categoryId, 'Categoria');
            assert_record_exists('marcas', 'id_marca', $brandId, 'Marca');
            assert_record_exists('proveedores', 'id_proveedor', $providerId, 'Proveedor');

            $data = [
                post_required_text('nombre_producto', 'Nombre', 150),
                post_optional_text('descripcion', 'Descripcion', 255),
                post_required_decimal('precio_compra', 'Precio de compra', 0, 99999999.99),
                post_required_decimal('precio_venta', 'Precio de venta', 0, 99999999.99),
                post_optional_text('color', 'Color', 50),
                $gender,
                $categoryId,
                $brandId,
                $providerId,
                post_optional_text('imagen', 'Ruta de imagen', 255),
            ];

            if ($id) {
                assert_record_exists('productos', 'id_producto', $id, 'Producto');
                execute_sql(
                    "UPDATE productos
                     SET nombre_producto=?, descripcion=?, precio_compra=?, precio_venta=?, color=?,
                         genero=?, id_categoria=?, id_marca=?, id_proveedor=?, imagen=?
                     WHERE id_producto=?",
                    array_merge($data, [$id])
                );
                flash('Producto actualizado.');
            } else {
                execute_sql(
                    "INSERT INTO productos
                       (nombre_producto, descripcion, precio_compra, precio_venta, color, genero,
                        id_categoria, id_marca, id_proveedor, imagen)
                     VALUES (?,?,?,?,?,?,?,?,?,?)",
                    $data
                );
                flash('Producto registrado.');
            }
        }
    } catch (Throwable $e) {
        flash('No se pudo guardar el producto: ' . $e->getMessage(), 'error');
    }

    redirect_to('productos');
}

$search = query_string('q');
$categoryFilter = query_string('categoria');
$brandFilter = query_string('marca');
$genderFilter = query_string('genero');
$providerFilter = query_string('proveedor');
$editId = (int)query_string('edit', '0');

$marcas = fetch_all("SELECT id_marca, nombre_marca FROM marcas ORDER BY nombre_marca");
$categorias = fetch_all("SELECT id_categoria, nombre_categoria FROM categorias ORDER BY nombre_categoria");
$proveedores = fetch_all("SELECT id_proveedor, nombre_empresa FROM proveedores ORDER BY nombre_empresa");
$generos = [
    'hombre' => 'Hombre',
    'mujer' => 'Mujer',
    'unisex' => 'Unisex',
    'nino' => 'Niño',
    'nina' => 'Niña',
];
$genderFilterKey = array_key_exists($genderFilter, $generos) ? $genderFilter : '';

$params = [];
$whereParts = [];
if ($search !== '') {
    $whereParts[] = "(p.nombre_producto LIKE ? OR m.nombre_marca LIKE ? OR c.nombre_categoria LIKE ? OR pr.nombre_empresa LIKE ? OR p.color LIKE ?)";
    $like = '%' . $search . '%';
    array_push($params, $like, $like, $like, $like, $like);
}
if ($categoryFilter !== '') {
    $whereParts[] = "p.id_categoria = ?";
    $params[] = (int)$categoryFilter;
}
if ($brandFilter !== '') {
    $whereParts[] = "p.id_marca = ?";
    $params[] = (int)$brandFilter;
}
if ($genderFilterKey !== '') {
    $whereParts[] = "LOWER(REPLACE(REPLACE(p.genero, CONVERT(0xC3B1 USING utf8mb4), 'n'), CONVERT(0xC391 USING utf8mb4), 'n')) = ?";
    $params[] = $genderFilterKey;
}
if ($providerFilter !== '') {
    $whereParts[] = "p.id_proveedor = ?";
    $params[] = (int)$providerFilter;
}
$where = $whereParts ? 'WHERE ' . implode(' AND ', $whereParts) : '';

$products = fetch_all(
    "SELECT p.*, m.nombre_marca, c.nombre_categoria, pr.nombre_empresa
     FROM productos p
     LEFT JOIN marcas m ON p.id_marca = m.id_marca
     LEFT JOIN categorias c ON p.id_categoria = c.id_categoria
     LEFT JOIN proveedores pr ON p.id_proveedor = pr.id_proveedor
     $where
     ORDER BY p.nombre_producto",
    $params
);

$editProduct = $editId ? fetch_one("SELECT * FROM productos WHERE id_producto = ?", [$editId]) : null;
$hasFilters = $search !== '' || $categoryFilter !== '' || $brandFilter !== '' || $genderFilterKey !== '' || $providerFilter !== '';
?>

<section class="toolbar">
    <div>
        <p class="eyebrow">Productos</p>
        <h2 class="section-title"><?= icon('productos', 'title-icon') ?> <?= $canManageProducts ? 'Gestion de productos' : 'Catalogo de productos' ?></h2>
    </div>
</section>

<section class="panel catalog-search-panel">
    <form class="catalog-search" method="get">
        <input type="hidden" name="page" value="productos">
        <label class="catalog-search-text">Buscar
            <input name="q" value="<?= h($search) ?>" placeholder="Producto, marca, categoria, proveedor o color">
        </label>
        <label>Categoria
            <select name="categoria">
                <option value="">Todas</option>
                <?php foreach ($categorias as $categoria): ?>
                    <option value="<?= h($categoria['id_categoria']) ?>"<?= selected($categoryFilter, (string)$categoria['id_categoria']) ?>><?= h($categoria['nombre_categoria']) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <label>Marca
            <select name="marca">
                <option value="">Todas</option>
                <?php foreach ($marcas as $marca): ?>
                    <option value="<?= h($marca['id_marca']) ?>"<?= selected($brandFilter, (string)$marca['id_marca']) ?>><?= h($marca['nombre_marca']) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <label>Genero
            <select name="genero">
                <option value="">Todos</option>
                <?php foreach ($generos as $genderKey => $genderLabel): ?>
                    <option value="<?= h($genderKey) ?>"<?= selected($genderFilterKey, $genderKey) ?>><?= h($genderLabel) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <label>Proveedor
            <select name="proveedor">
                <option value="">Todos</option>
                <?php foreach ($proveedores as $proveedor): ?>
                    <option value="<?= h($proveedor['id_proveedor']) ?>"<?= selected($providerFilter, (string)$proveedor['id_proveedor']) ?>><?= h($proveedor['nombre_empresa']) ?></option>
                <?php endforeach; ?>
            </select>
        </label>
        <div class="catalog-search-actions">
            <button class="btn btn-primary" type="submit"><?= icon('search') ?> Buscar</button>
            <a class="btn btn-light" href="index.php?page=productos"><?= icon('clear') ?> Limpiar</a>
        </div>
    </form>
    <div class="filter-summary">
        <span class="badge badge-neutral"><?= count($products) ?> producto<?= count($products) === 1 ? '' : 's' ?></span>
        <?php if ($hasFilters): ?>
            <span class="badge badge-ok">Filtros activos</span>
        <?php else: ?>
            <span class="badge badge-neutral">Sin filtros</span>
        <?php endif; ?>
    </div>
</section>

<?php if ($canManageProducts): ?>
    <section class="panel">
        <div class="panel-header">
            <div>
                <p class="eyebrow"><?= $editProduct ? 'Editar' : 'Nuevo' ?></p>
                <h2 class="section-title"><?= icon($editProduct ? 'edit' : 'plus', 'title-icon') ?> <?= $editProduct ? h($editProduct['nombre_producto']) : 'Registrar producto' ?></h2>
            </div>
            <?php if ($editProduct): ?>
                <a class="btn btn-light" href="index.php?page=productos"><?= icon('clear') ?> Cancelar edicion</a>
            <?php endif; ?>
        </div>
        <form method="post" class="form-grid">
            <?= csrf_field() ?>
            <input type="hidden" name="action" value="save">
            <input type="hidden" name="id_producto" value="<?= h($editProduct['id_producto'] ?? '') ?>">
            <label>Nombre
                <input name="nombre_producto" maxlength="150" required value="<?= h($editProduct['nombre_producto'] ?? '') ?>">
            </label>
            <label>Precio compra
                <input name="precio_compra" type="number" min="0" max="99999999.99" step="0.01" required value="<?= h($editProduct['precio_compra'] ?? '') ?>">
            </label>
            <label>Precio venta
                <input name="precio_venta" type="number" min="0" max="99999999.99" step="0.01" required value="<?= h($editProduct['precio_venta'] ?? '') ?>">
            </label>
            <label>Genero
                <select name="genero" required>
                    <?php foreach ($generos as $genero): ?>
                        <option value="<?= h($genero) ?>"<?= selected($editProduct['genero'] ?? '', $genero) ?>><?= h($genero) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Color
                <input name="color" maxlength="50" value="<?= h($editProduct['color'] ?? '') ?>">
            </label>
            <label>Categoria
                <select name="id_categoria" required>
                    <?php foreach ($categorias as $categoria): ?>
                        <option value="<?= h($categoria['id_categoria']) ?>"<?= selected($editProduct['id_categoria'] ?? '', $categoria['id_categoria']) ?>><?= h($categoria['nombre_categoria']) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Marca
                <select name="id_marca" required>
                    <?php foreach ($marcas as $marca): ?>
                        <option value="<?= h($marca['id_marca']) ?>"<?= selected($editProduct['id_marca'] ?? '', $marca['id_marca']) ?>><?= h($marca['nombre_marca']) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label>Proveedor
                <select name="id_proveedor" required>
                    <?php foreach ($proveedores as $proveedor): ?>
                        <option value="<?= h($proveedor['id_proveedor']) ?>"<?= selected($editProduct['id_proveedor'] ?? '', $proveedor['id_proveedor']) ?>><?= h($proveedor['nombre_empresa']) ?></option>
                    <?php endforeach; ?>
                </select>
            </label>
            <label class="grid-span-2">Descripcion
                <textarea name="descripcion" maxlength="255"><?= h($editProduct['descripcion'] ?? '') ?></textarea>
            </label>
            <label>Ruta imagen
                <input name="imagen" maxlength="255" placeholder="uploads/productos/zapato.jpg" value="<?= h($editProduct['imagen'] ?? '') ?>">
            </label>
            <button class="btn btn-primary" type="submit"><?= icon('save') ?> Guardar</button>
        </form>
    </section>
<?php endif; ?>

<section class="panel">
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Imagen</th><th>Producto</th><th>Marca</th><th>Categoria</th><th>Genero</th><th>Color</th><th>Compra</th><th>Venta</th><th>Proveedor</th><th></th>
                </tr>
            </thead>
            <tbody>
            <?php foreach ($products as $product): ?>
                <tr>
                    <td><?= product_image($product['imagen'], $product['nombre_producto']) ?></td>
                    <td>
                        <strong><?= h($product['nombre_producto']) ?></strong>
                        <br><small><?= h($product['descripcion']) ?></small>
                    </td>
                    <td><?= h($product['nombre_marca']) ?></td>
                    <td><?= h($product['nombre_categoria']) ?></td>
                    <td><?= h($product['genero']) ?></td>
                    <td><?= h($product['color']) ?></td>
                    <td><?= money($product['precio_compra']) ?></td>
                    <td><?= money($product['precio_venta']) ?></td>
                    <td><?= h($product['nombre_empresa']) ?></td>
                    <td>
                        <?php if ($canManageProducts): ?>
                            <a class="btn btn-sm" href="index.php?page=productos&edit=<?= h($product['id_producto']) ?>"><?= icon('edit') ?> Editar</a>
                        <?php endif; ?>
                    </td>
                </tr>
            <?php endforeach; ?>
            </tbody>
        </table>
    </div>
    <?php if (!$products): ?>
        <?php empty_state('No se encontraron productos.'); ?>
    <?php endif; ?>
</section>
