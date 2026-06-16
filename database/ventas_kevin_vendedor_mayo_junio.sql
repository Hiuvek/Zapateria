USE zapateria_proyecto;
SET NAMES utf8mb4;
START TRANSACTION;

SET @rol_vendedor := (SELECT id_rol FROM roles WHERE nombre_rol = 'Vendedor' LIMIT 1);

INSERT INTO empleados (nombre, apellido, puesto, usuario, contrasena_hash, estado, id_rol)
SELECT 'Kevin Manuel', 'Gomez Nava', 'Vendedor', 'vendedor_kevin', '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe', 'activo', @rol_vendedor
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM empleados WHERE usuario = 'vendedor_kevin');

SET @kevin_vendedor_id := (SELECT id_empleado FROM empleados WHERE usuario = 'vendedor_kevin' LIMIT 1);

UPDATE empleados
SET nombre = 'Kevin Manuel',
    apellido = 'Gomez Nava',
    puesto = 'Vendedor',
    estado = 'activo',
    id_rol = @rol_vendedor,
    contrasena_hash = COALESCE(NULLIF(contrasena_hash, ''), '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe')
WHERE id_empleado = @kevin_vendedor_id;

CREATE TEMPORARY TABLE tmp_ventas_kevin (
  fecha_venta DATETIME PRIMARY KEY,
  id_cliente INT NULL
);

INSERT INTO tmp_ventas_kevin (fecha_venta, id_cliente) VALUES
('2026-05-01 18:40:00', 1),
('2026-05-03 16:20:00', 2),
('2026-05-05 19:15:00', 3),
('2026-05-07 18:05:00', 4),
('2026-05-09 13:40:00', 5),
('2026-05-11 18:35:00', NULL),
('2026-05-13 11:25:00', 1),
('2026-05-15 19:30:00', 2),
('2026-05-17 14:45:00', 3),
('2026-05-19 18:00:00', 4),
('2026-05-21 12:15:00', 5),
('2026-05-23 17:50:00', NULL),
('2026-05-25 13:05:00', 1),
('2026-05-27 18:25:00', 2),
('2026-05-29 19:10:00', 3),
('2026-05-31 16:35:00', 4),
('2026-06-02 12:50:00', 5),
('2026-06-04 18:45:00', NULL),
('2026-06-06 13:30:00', 1),
('2026-06-08 19:00:00', 2),
('2026-06-10 11:40:00', 3),
('2026-06-12 17:15:00', 4),
('2026-06-14 14:05:00', 5),
('2026-06-16 18:55:00', NULL),
('2026-06-18 16:10:00', 1),
('2026-06-20 12:05:00', 2);

INSERT INTO ventas (fecha_venta, total_venta, id_empleado, id_cliente)
SELECT tv.fecha_venta, 0, @kevin_vendedor_id, tv.id_cliente
FROM tmp_ventas_kevin tv
WHERE NOT EXISTS (
  SELECT 1 FROM ventas v WHERE v.fecha_venta = tv.fecha_venta
);

CREATE TEMPORARY TABLE tmp_detalles_kevin (
  fecha_venta DATETIME,
  id_producto INT,
  id_talla INT,
  cantidad INT,
  PRIMARY KEY (fecha_venta, id_producto, id_talla)
);

INSERT INTO tmp_detalles_kevin (fecha_venta, id_producto, id_talla, cantidad) VALUES
('2026-05-01 18:40:00', 1, 8, 1),
('2026-05-01 18:40:00', 6, 3, 1),
('2026-05-03 16:20:00', 2, 6, 1),
('2026-05-05 19:15:00', 10, 8, 1),
('2026-05-05 19:15:00', 9, 5, 1),
('2026-05-07 18:05:00', 4, 7, 1),
('2026-05-09 13:40:00', 3, 4, 1),
('2026-05-09 13:40:00', 6, 4, 2),
('2026-05-11 18:35:00', 5, 10, 1),
('2026-05-13 11:25:00', 7, 10, 1),
('2026-05-15 19:30:00', 8, 9, 1),
('2026-05-15 19:30:00', 9, 7, 1),
('2026-05-17 14:45:00', 1, 9, 1),
('2026-05-19 18:00:00', 2, 7, 1),
('2026-05-19 18:00:00', 6, 5, 1),
('2026-05-21 12:15:00', 10, 9, 1),
('2026-05-23 17:50:00', 4, 8, 1),
('2026-05-23 17:50:00', 3, 5, 1),
('2026-05-25 13:05:00', 5, 11, 1),
('2026-05-27 18:25:00', 7, 9, 1),
('2026-05-27 18:25:00', 1, 10, 1),
('2026-05-29 19:10:00', 9, 9, 2),
('2026-05-31 16:35:00', 6, 3, 2),
('2026-06-02 12:50:00', 2, 8, 1),
('2026-06-02 12:50:00', 8, 8, 1),
('2026-06-04 18:45:00', 10, 8, 1),
('2026-06-06 13:30:00', 3, 3, 1),
('2026-06-06 13:30:00', 9, 7, 1),
('2026-06-08 19:00:00', 1, 7, 1),
('2026-06-10 11:40:00', 4, 7, 1),
('2026-06-10 11:40:00', 6, 4, 1),
('2026-06-12 17:15:00', 5, 10, 1),
('2026-06-14 14:05:00', 7, 10, 1),
('2026-06-14 14:05:00', 8, 9, 1),
('2026-06-16 18:55:00', 2, 6, 1),
('2026-06-18 16:10:00', 10, 9, 1),
('2026-06-18 16:10:00', 9, 5, 1),
('2026-06-20 12:05:00', 1, 8, 1),
('2026-06-20 12:05:00', 6, 3, 2);

CREATE TEMPORARY TABLE tmp_detalles_kevin_ids AS
SELECT v.id_venta,
       d.id_producto,
       d.id_talla,
       d.cantidad
FROM tmp_detalles_kevin d
JOIN ventas v ON v.fecha_venta = d.fecha_venta;

INSERT INTO detalle_venta (id_venta, id_producto, id_talla, cantidad, precio_unitario, subtotal)
SELECT d.id_venta,
       d.id_producto,
       d.id_talla,
       d.cantidad,
       p.precio_venta,
       d.cantidad * p.precio_venta
FROM tmp_detalles_kevin_ids d
JOIN productos p ON p.id_producto = d.id_producto
WHERE NOT EXISTS (
  SELECT 1
  FROM detalle_venta dv
  WHERE dv.id_venta = d.id_venta
    AND dv.id_producto = d.id_producto
    AND dv.id_talla = d.id_talla
);

UPDATE ventas v
JOIN (
  SELECT id_venta, SUM(subtotal) AS total
  FROM detalle_venta
  GROUP BY id_venta
) d ON d.id_venta = v.id_venta
SET v.total_venta = d.total;

DROP TEMPORARY TABLE IF EXISTS tmp_detalles_kevin;
DROP TEMPORARY TABLE IF EXISTS tmp_detalles_kevin_ids;
DROP TEMPORARY TABLE IF EXISTS tmp_ventas_kevin;

COMMIT;
