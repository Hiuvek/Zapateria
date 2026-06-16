USE zapateria_proyecto;
SET NAMES utf8mb4;

UPDATE devoluciones
SET motivo = 'Talla incorrecta, cliente solicitó cambio'
WHERE id_devolucion = 1;

ALTER TABLE ventas
  MODIFY id_cliente INT DEFAULT NULL COMMENT 'NULL = venta anónima';

ALTER TABLE auditoria_empleados
  MODIFY usuario_modificacion VARCHAR(100) DEFAULT NULL COMMENT 'Usuario que realizó el cambio (USER() o variable de sesión)';

DROP PROCEDURE IF EXISTS sp_ventas_por_periodo;
DELIMITER $$
CREATE PROCEDURE sp_ventas_por_periodo(
  IN p_fecha_inicio DATE,
  IN p_fecha_fin    DATE
)
BEGIN
  SELECT
    v.id_venta,
    v.fecha_venta,
    IFNULL(CONCAT(c.nombre,' ',c.apellido),'Anónimo') AS cliente,
    CONCAT(e.nombre,' ',e.apellido) AS empleado,
    v.total_venta
  FROM ventas v
  JOIN empleados e ON v.id_empleado=e.id_empleado
  LEFT JOIN clientes c ON v.id_cliente=c.id_cliente
  WHERE DATE(v.fecha_venta) BETWEEN p_fecha_inicio AND p_fecha_fin
  ORDER BY v.fecha_venta DESC;
END $$
DELIMITER ;

DROP PROCEDURE IF EXISTS sp_stock_bajo;
DELIMITER $$
CREATE PROCEDURE sp_stock_bajo()
BEGIN
  SELECT * FROM v_stock_bajo ORDER BY stock ASC;
END $$
DELIMITER ;
