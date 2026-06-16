USE zapateria_proyecto;
SET NAMES utf8mb4;

-- Corrige los valores permitidos para genero y regenera vistas con UTF-8.
ALTER TABLE productos
  MODIFY genero ENUM('Hombre','Mujer','Unisex','Niño','Niña') NULL;

CREATE OR REPLACE VIEW v_stock_actual AS
SELECT
  p.id_producto,
  p.nombre_producto,
  p.color,
  p.genero,
  t.numero_talla,
  t.sistema_talla,
  i.stock,
  i.stock_minimo,
  CASE WHEN i.stock <= i.stock_minimo THEN 'Bajo' ELSE 'Normal' END AS estado_stock
FROM inventario i
JOIN productos p ON i.id_producto = p.id_producto
JOIN tallas t ON i.id_talla = t.id_talla;

CREATE OR REPLACE VIEW v_ventas_detalle AS
SELECT
  v.id_venta,
  v.fecha_venta,
  v.total_venta,
  CONCAT(e.nombre,' ',e.apellido) AS empleado,
  IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') AS cliente
FROM ventas v
JOIN empleados e ON v.id_empleado = e.id_empleado
LEFT JOIN clientes c ON v.id_cliente = c.id_cliente;

CREATE OR REPLACE VIEW v_stock_bajo AS
SELECT * FROM v_stock_actual WHERE estado_stock = 'Bajo';

-- Recalcula encabezados por si una base existente tiene totales desfasados.
UPDATE ventas v
SET total_venta = (
  SELECT COALESCE(SUM(d.subtotal),0)
  FROM detalle_venta d
  WHERE d.id_venta = v.id_venta
);

UPDATE compras c
SET total_compra = (
  SELECT COALESCE(SUM(d.subtotal),0)
  FROM detalle_compra d
  WHERE d.id_compra = c.id_compra
);

-- Validaciones de integridad para cantidades y valores monetarios.
ALTER TABLE inventario
  ADD CONSTRAINT chk_inventario_requeridos CHECK (id_producto IS NOT NULL AND id_talla IS NOT NULL AND stock IS NOT NULL AND stock_minimo IS NOT NULL),
  ADD CONSTRAINT chk_inventario_stock CHECK (stock >= 0),
  ADD CONSTRAINT chk_inventario_minimo CHECK (stock_minimo >= 0);

ALTER TABLE productos
  ADD CONSTRAINT chk_producto_requeridos CHECK (nombre_producto IS NOT NULL AND TRIM(nombre_producto) <> '' AND precio_compra IS NOT NULL AND precio_venta IS NOT NULL AND genero IS NOT NULL AND id_categoria IS NOT NULL AND id_marca IS NOT NULL AND id_proveedor IS NOT NULL),
  ADD CONSTRAINT chk_producto_precio_compra CHECK (precio_compra >= 0),
  ADD CONSTRAINT chk_producto_precio_venta CHECK (precio_venta >= 0);

ALTER TABLE ventas
  ADD CONSTRAINT chk_venta_requeridos CHECK (id_empleado IS NOT NULL AND total_venta IS NOT NULL),
  ADD CONSTRAINT chk_venta_total CHECK (total_venta >= 0);

ALTER TABLE detalle_venta
  ADD CONSTRAINT chk_detalle_venta_requeridos CHECK (id_venta IS NOT NULL AND id_producto IS NOT NULL AND id_talla IS NOT NULL AND cantidad IS NOT NULL AND precio_unitario IS NOT NULL AND subtotal IS NOT NULL),
  ADD CONSTRAINT chk_detalle_venta_cantidad CHECK (cantidad > 0),
  ADD CONSTRAINT chk_detalle_venta_precio CHECK (precio_unitario >= 0),
  ADD CONSTRAINT chk_detalle_venta_subtotal CHECK (subtotal >= 0);

ALTER TABLE compras
  ADD CONSTRAINT chk_compra_requeridos CHECK (id_proveedor IS NOT NULL AND total_compra IS NOT NULL),
  ADD CONSTRAINT chk_compra_total CHECK (total_compra >= 0);

ALTER TABLE detalle_compra
  ADD CONSTRAINT chk_detalle_compra_requeridos CHECK (id_compra IS NOT NULL AND id_producto IS NOT NULL AND id_talla IS NOT NULL AND cantidad IS NOT NULL AND costo_unitario IS NOT NULL AND subtotal IS NOT NULL),
  ADD CONSTRAINT chk_detalle_compra_cantidad CHECK (cantidad > 0),
  ADD CONSTRAINT chk_detalle_compra_costo CHECK (costo_unitario >= 0),
  ADD CONSTRAINT chk_detalle_compra_subtotal CHECK (subtotal >= 0);

ALTER TABLE devoluciones
  ADD CONSTRAINT chk_devolucion_requeridos CHECK (id_venta IS NOT NULL AND id_producto IS NOT NULL AND id_talla IS NOT NULL AND cantidad IS NOT NULL AND id_empleado IS NOT NULL AND motivo IS NOT NULL AND TRIM(motivo) <> ''),
  ADD CONSTRAINT chk_devolucion_cantidad CHECK (cantidad > 0);

ALTER TABLE clientes
  ADD CONSTRAINT chk_cliente_nombre CHECK (nombre IS NOT NULL AND TRIM(nombre) <> '');

ALTER TABLE proveedores
  ADD CONSTRAINT chk_proveedor_nombre CHECK (nombre_empresa IS NOT NULL AND TRIM(nombre_empresa) <> '');

ALTER TABLE marcas
  ADD CONSTRAINT chk_marca_nombre CHECK (nombre_marca IS NOT NULL AND TRIM(nombre_marca) <> '');

ALTER TABLE categorias
  ADD CONSTRAINT chk_categoria_nombre CHECK (nombre_categoria IS NOT NULL AND TRIM(nombre_categoria) <> '');

ALTER TABLE tallas
  ADD CONSTRAINT chk_talla_requeridos CHECK (numero_talla IS NOT NULL AND TRIM(numero_talla) <> '' AND sistema_talla IS NOT NULL AND TRIM(sistema_talla) <> '');

ALTER TABLE empleados
  ADD CONSTRAINT chk_empleado_requeridos CHECK (nombre IS NOT NULL AND TRIM(nombre) <> '' AND apellido IS NOT NULL AND TRIM(apellido) <> '' AND puesto IS NOT NULL AND TRIM(puesto) <> '' AND usuario IS NOT NULL AND TRIM(usuario) <> '' AND contrasena_hash IS NOT NULL AND id_rol IS NOT NULL AND estado IS NOT NULL);
