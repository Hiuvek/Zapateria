USE zapateria_proyecto;
SET NAMES utf8mb4;
START TRANSACTION;

-- Compras para reabastecer inventario entre mayo y junio.
INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-05-02 08:45:00',0,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-05-02 08:45:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-05-02 08:45:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,1,7,12,780.00,9360.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=1 AND id_talla=7);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,2,7,10,650.00,6500.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=2 AND id_talla=7);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,7,9,8,850.00,6800.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=7 AND id_talla=9);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-05-09 09:20:00',0,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-05-09 09:20:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-05-09 09:20:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,4,7,12,480.00,5760.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=4 AND id_talla=7);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,10,8,10,950.00,9500.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=10 AND id_talla=8);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,3,4,9,550.00,4950.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=3 AND id_talla=4);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-05-18 10:10:00',0,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-05-18 10:10:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-05-18 10:10:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,5,10,10,700.00,7000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=5 AND id_talla=10);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,6,4,14,250.00,3500.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=6 AND id_talla=4);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,9,7,12,300.00,3600.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=9 AND id_talla=7);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-05-27 08:55:00',0,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-05-27 08:55:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-05-27 08:55:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,1,9,8,780.00,6240.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=1 AND id_talla=9);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,2,8,8,650.00,5200.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=2 AND id_talla=8);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,8,9,10,620.00,6200.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=8 AND id_talla=9);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-06-04 09:30:00',0,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-06-04 09:30:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-06-04 09:30:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,10,9,12,950.00,11400.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=10 AND id_talla=9);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,4,8,8,480.00,3840.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=4 AND id_talla=8);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,3,5,8,550.00,4400.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=3 AND id_talla=5);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-06-13 10:05:00',0,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-06-13 10:05:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-06-13 10:05:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,6,3,16,250.00,4000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=6 AND id_talla=3);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,5,11,8,700.00,5600.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=5 AND id_talla=11);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,9,9,10,300.00,3000.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=9 AND id_talla=9);

INSERT INTO compras (fecha_compra,total_compra,id_proveedor)
SELECT '2026-06-19 08:40:00',0,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM compras WHERE fecha_compra='2026-06-19 08:40:00');
SET @compra_id := (SELECT id_compra FROM compras WHERE fecha_compra='2026-06-19 08:40:00' LIMIT 1);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,7,10,6,850.00,5100.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=7 AND id_talla=10);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,1,10,8,780.00,6240.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=1 AND id_talla=10);
INSERT INTO detalle_compra (id_compra,id_producto,id_talla,cantidad,costo_unitario,subtotal)
SELECT @compra_id,2,6,8,650.00,5200.00 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM detalle_compra WHERE id_compra=@compra_id AND id_producto=2 AND id_talla=6);

-- Ventas registradas hasta el 20 de junio.
INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-02 17:30:00',0,2,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-02 17:30:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-02 17:30:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,1,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=1 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=1 AND id_talla=7);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,2,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=2 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=2 AND id_talla=7);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-04 13:10:00',0,2,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-04 13:10:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-04 13:10:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,4,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=4 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=4 AND id_talla=7);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-06 18:20:00',0,2,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-06 18:20:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-06 18:20:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,10,8,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=10 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=10 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-08 11:45:00',0,2,4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-08 11:45:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-08 11:45:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,6,4,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=6 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=6 AND id_talla=4);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-09 16:30:00',0,2,5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-09 16:30:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-09 16:30:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,3,4,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=3 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=3 AND id_talla=4);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,9,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=9 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=9 AND id_talla=7);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-11 12:25:00',0,2,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-11 12:25:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-11 12:25:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,5,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=5 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=5 AND id_talla=10);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-13 19:05:00',0,2,NULL FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-13 19:05:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-13 19:05:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,7,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=7 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=7 AND id_talla=9);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-14 10:40:00',0,2,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-14 10:40:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-14 10:40:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,8,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=8 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=8 AND id_talla=9);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,6,3,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=6 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=6 AND id_talla=3);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-16 15:15:00',0,2,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-16 15:15:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-16 15:15:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,1,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=1 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=1 AND id_talla=9);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-18 17:00:00',0,2,4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-18 17:00:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-18 17:00:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,2,8,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=2 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=2 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-20 12:50:00',0,2,5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-20 12:50:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-20 12:50:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,10,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=10 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=10 AND id_talla=9);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,4,8,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=4 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=4 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-22 18:10:00',0,2,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-22 18:10:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-22 18:10:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,9,5,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=9 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=9 AND id_talla=5);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-24 14:20:00',0,2,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-24 14:20:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-24 14:20:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,5,11,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=5 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=5 AND id_talla=11);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,6,5,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=6 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=6 AND id_talla=5);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-26 09:35:00',0,2,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-26 09:35:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-26 09:35:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,3,5,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=3 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=3 AND id_talla=5);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-28 16:05:00',0,2,NULL FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-28 16:05:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-28 16:05:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,1,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=1 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=1 AND id_talla=10);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,8,8,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=8 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=8 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-05-30 19:25:00',0,2,4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-05-30 19:25:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-30 19:25:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,2,6,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=2 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=2 AND id_talla=6);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,7,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=7 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=7 AND id_talla=10);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-01 11:10:00',0,2,5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-01 11:10:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-01 11:10:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,10,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=10 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=10 AND id_talla=10);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-03 13:45:00',0,2,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-03 13:45:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-03 13:45:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,4,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=4 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=4 AND id_talla=9);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,6,3,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=6 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=6 AND id_talla=3);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-05 18:30:00',0,2,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-05 18:30:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-05 18:30:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,1,8,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=1 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=1 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-07 12:05:00',0,2,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-07 12:05:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-07 12:05:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,9,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=9 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=9 AND id_talla=7);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,5,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=5 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=5 AND id_talla=9);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-09 17:40:00',0,2,4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-09 17:40:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-09 17:40:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,3,3,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=3 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=3 AND id_talla=3);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-11 10:15:00',0,2,5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-11 10:15:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-11 10:15:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,2,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=2 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=2 AND id_talla=7);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,10,8,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=10 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=10 AND id_talla=8);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-13 16:50:00',0,2,NULL FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-13 16:50:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-13 16:50:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,7,11,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=7 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=7 AND id_talla=11);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-15 14:00:00',0,2,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-15 14:00:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-15 14:00:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,6,4,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=6 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=6 AND id_talla=4);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,8,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=8 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=8 AND id_talla=10);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-17 19:10:00',0,2,2 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-17 19:10:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-17 19:10:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,1,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=1 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=1 AND id_talla=7);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,4,7,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=4 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=4 AND id_talla=7);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-18 12:35:00',0,2,3 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-18 12:35:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-18 12:35:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,5,10,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=5 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=5 AND id_talla=10);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-19 18:45:00',0,2,4 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-19 18:45:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-19 18:45:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,10,9,2,p.precio_venta,(2*p.precio_venta) FROM productos p
WHERE p.id_producto=10 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=10 AND id_talla=9);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-20 10:30:00',0,2,5 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-20 10:30:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-20 10:30:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,2,8,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=2 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=2 AND id_talla=8);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,9,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=9 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=9 AND id_talla=9);

INSERT INTO ventas (fecha_venta,total_venta,id_empleado,id_cliente)
SELECT '2026-06-20 17:20:00',0,2,NULL FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM ventas WHERE fecha_venta='2026-06-20 17:20:00');
SET @venta_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-20 17:20:00' LIMIT 1);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,7,9,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=7 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=7 AND id_talla=9);
INSERT INTO detalle_venta (id_venta,id_producto,id_talla,cantidad,precio_unitario,subtotal)
SELECT @venta_id,3,4,1,p.precio_venta,(1*p.precio_venta) FROM productos p
WHERE p.id_producto=3 AND NOT EXISTS (SELECT 1 FROM detalle_venta WHERE id_venta=@venta_id AND id_producto=3 AND id_talla=4);

-- Devoluciones para reportes de motivos y control de inventario.
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-09 16:30:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,9,7,1,'Cambio por ajuste de talla','2026-05-12 10:15:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-05-12 10:15:00');
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-20 12:50:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,4,8,1,'Cliente solicitó cambio de modelo','2026-05-21 11:10:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-05-21 11:10:00');
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-05-30 19:25:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,7,10,1,'Molestia en empeine','2026-05-31 12:40:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-05-31 12:40:00');
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-05 18:30:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,1,8,1,'Cambio por talla incorrecta','2026-06-06 09:55:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-06-06 09:55:00');
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-15 14:00:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,6,4,1,'Defecto en correa','2026-06-16 16:20:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-06-16 16:20:00');
SET @venta_dev_id := (SELECT id_venta FROM ventas WHERE fecha_venta='2026-06-19 18:45:00' LIMIT 1);
INSERT INTO devoluciones (id_venta,id_producto,id_talla,cantidad,motivo,fecha_devolucion,id_empleado)
SELECT @venta_dev_id,10,9,1,'Cliente prefirió otro color','2026-06-20 19:00:00',2 FROM DUAL
WHERE @venta_dev_id IS NOT NULL AND NOT EXISTS (SELECT 1 FROM devoluciones WHERE fecha_devolucion='2026-06-20 19:00:00');

UPDATE ventas v SET total_venta=(SELECT COALESCE(SUM(d.subtotal),0) FROM detalle_venta d WHERE d.id_venta=v.id_venta);
UPDATE compras c SET total_compra=(SELECT COALESCE(SUM(d.subtotal),0) FROM detalle_compra d WHERE d.id_compra=c.id_compra);
COMMIT;
