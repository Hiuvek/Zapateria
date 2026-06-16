-- ============================================================
--  ZAPATERÍA PROYECTO - Script completo
--  Motor: MySQL 8.0+
--  Incluye: tablas, datos de prueba, vistas,
--           triggers y stored procedures
-- ============================================================

CREATE DATABASE IF NOT EXISTS zapateria_proyecto
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE zapateria_proyecto;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ============================================================
-- TABLAS
-- ============================================================

-- ------------------------------------------------------------
-- 1. ROLES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `roles`;
CREATE TABLE `roles` (
  `id_rol`      INT          NOT NULL AUTO_INCREMENT,
  `nombre_rol`  VARCHAR(50)  NOT NULL,
  `descripcion` VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 2. EMPLEADOS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `empleados`;
CREATE TABLE `empleados` (
  `id_empleado`     INT          NOT NULL AUTO_INCREMENT,
  `nombre`          VARCHAR(100) DEFAULT NULL,
  `apellido`        VARCHAR(100) DEFAULT NULL,
  `puesto`          VARCHAR(100) DEFAULT NULL,
  `usuario`         VARCHAR(100) UNIQUE DEFAULT NULL,
  `contrasena_hash` VARCHAR(255) DEFAULT NULL COMMENT 'Guardar hash bcrypt/argon2, nunca texto plano',
  `fecha_registro`  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  `estado`          ENUM('activo','inactivo') DEFAULT 'activo',
  `id_rol`          INT          DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  KEY `fk_empleado_rol` (`id_rol`),
  CONSTRAINT `fk_empleado_rol` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 3. CLIENTES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `clientes`;
CREATE TABLE `clientes` (
  `id_cliente`     INT          NOT NULL AUTO_INCREMENT,
  `nombre`         VARCHAR(100) DEFAULT NULL,
  `apellido`       VARCHAR(100) DEFAULT NULL,
  `telefono`       VARCHAR(20)  DEFAULT NULL,
  `correo`         VARCHAR(100) DEFAULT NULL,
  `direccion`      VARCHAR(255) DEFAULT NULL,
  `fecha_registro` DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 4. PROVEEDORES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `proveedores`;
CREATE TABLE `proveedores` (
  `id_proveedor`   INT          NOT NULL AUTO_INCREMENT,
  `nombre_empresa` VARCHAR(150) DEFAULT NULL,
  `telefono`       VARCHAR(20)  DEFAULT NULL,
  `correo`         VARCHAR(100) DEFAULT NULL,
  `direccion`      VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 5. MARCAS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `marcas`;
CREATE TABLE `marcas` (
  `id_marca`    INT          NOT NULL AUTO_INCREMENT,
  `nombre_marca`VARCHAR(100) DEFAULT NULL,
  `pais_origen` VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (`id_marca`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 6. CATEGORÍAS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `categorias`;
CREATE TABLE `categorias` (
  `id_categoria`    INT          NOT NULL AUTO_INCREMENT,
  `nombre_categoria`VARCHAR(100) DEFAULT NULL,
  `descripcion`     VARCHAR(255) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 7. TALLAS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `tallas`;
CREATE TABLE `tallas` (
  `id_talla`     INT         NOT NULL AUTO_INCREMENT,
  `numero_talla` VARCHAR(10) DEFAULT NULL,
  `sistema_talla`VARCHAR(20) DEFAULT NULL,
  PRIMARY KEY (`id_talla`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 8. PRODUCTOS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `productos`;
CREATE TABLE `productos` (
  `id_producto`        INT           NOT NULL AUTO_INCREMENT,
  `nombre_producto`    VARCHAR(150)  DEFAULT NULL,
  `descripcion`        VARCHAR(255)  DEFAULT NULL,
  `precio_compra`      DECIMAL(10,2) DEFAULT NULL,
  `precio_venta`       DECIMAL(10,2) DEFAULT NULL,
  `color`              VARCHAR(50)   DEFAULT NULL,
  `genero`             ENUM('Hombre','Mujer','Unisex','Niño','Niña') DEFAULT NULL,
  `id_categoria`       INT           DEFAULT NULL,
  `id_marca`           INT           DEFAULT NULL,
  `id_proveedor`       INT           DEFAULT NULL,
  `fecha_registro`     DATETIME      DEFAULT CURRENT_TIMESTAMP,
  `imagen`             VARCHAR(255)  DEFAULT NULL COMMENT 'Ruta relativa: uploads/productos/archivo.jpg',
  `ultima_modificacion`DATETIME      DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_marca`     (`id_marca`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`id_marca`)     REFERENCES `marcas`     (`id_marca`),
  CONSTRAINT `productos_ibfk_3` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores`(`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 9. INVENTARIO
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `inventario`;
CREATE TABLE `inventario` (
  `id_inventario`      INT      NOT NULL AUTO_INCREMENT,
  `id_producto`        INT      DEFAULT NULL,
  `id_talla`           INT      DEFAULT NULL,
  `stock`              INT      DEFAULT 0,
  `stock_minimo`       INT      DEFAULT 5,
  `ultima_actualizacion`DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_inventario`),
  UNIQUE KEY `uq_producto_talla` (`id_producto`, `id_talla`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla`    (`id_talla`),
  CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`),
  CONSTRAINT `inventario_ibfk_2` FOREIGN KEY (`id_talla`)    REFERENCES `tallas`   (`id_talla`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 10. VENTAS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `ventas`;
CREATE TABLE `ventas` (
  `id_venta`   INT           NOT NULL AUTO_INCREMENT,
  `fecha_venta`DATETIME      DEFAULT CURRENT_TIMESTAMP,
  `total_venta`DECIMAL(10,2) DEFAULT 0.00,
  `id_empleado`INT           DEFAULT NULL,
  `id_cliente` INT           DEFAULT NULL COMMENT 'NULL = venta anónima',
  PRIMARY KEY (`id_venta`),
  KEY `fk_empleado_venta` (`id_empleado`),
  KEY `fk_cliente_venta`  (`id_cliente`),
  CONSTRAINT `fk_empleado_venta` FOREIGN KEY (`id_empleado`) REFERENCES `empleados`(`id_empleado`),
  CONSTRAINT `fk_cliente_venta`  FOREIGN KEY (`id_cliente`)  REFERENCES `clientes` (`id_cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 11. DETALLE_VENTA
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `detalle_venta`;
CREATE TABLE `detalle_venta` (
  `id_detalle_venta`INT           NOT NULL AUTO_INCREMENT,
  `id_venta`        INT           DEFAULT NULL,
  `id_producto`     INT           DEFAULT NULL,
  `id_talla`        INT           DEFAULT NULL,
  `cantidad`        INT           DEFAULT NULL,
  `precio_unitario` DECIMAL(10,2) DEFAULT NULL,
  `subtotal`        DECIMAL(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_venta`),
  KEY `id_venta`    (`id_venta`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla`    (`id_talla`),
  CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`)    REFERENCES `ventas`  (`id_venta`),
  CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`),
  CONSTRAINT `detalle_venta_ibfk_3` FOREIGN KEY (`id_talla`)    REFERENCES `tallas`  (`id_talla`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 12. COMPRAS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `compras`;
CREATE TABLE `compras` (
  `id_compra`   INT           NOT NULL AUTO_INCREMENT,
  `fecha_compra`DATETIME      DEFAULT CURRENT_TIMESTAMP,
  `total_compra`DECIMAL(10,2) DEFAULT 0.00,
  `id_proveedor`INT           DEFAULT NULL,
  PRIMARY KEY (`id_compra`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores`(`id_proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 13. DETALLE_COMPRA
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `detalle_compra`;
CREATE TABLE `detalle_compra` (
  `id_detalle_compra`INT           NOT NULL AUTO_INCREMENT,
  `id_compra`        INT           DEFAULT NULL,
  `id_producto`      INT           DEFAULT NULL,
  `id_talla`         INT           DEFAULT NULL,
  `cantidad`         INT           DEFAULT NULL,
  `costo_unitario`   DECIMAL(10,2) DEFAULT NULL,
  `subtotal`         DECIMAL(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_compra`),
  KEY `id_compra`   (`id_compra`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla`    (`id_talla`),
  CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`id_compra`)   REFERENCES `compras` (`id_compra`),
  CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`),
  CONSTRAINT `detalle_compra_ibfk_3` FOREIGN KEY (`id_talla`)    REFERENCES `tallas`  (`id_talla`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 14. DEVOLUCIONES
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `devoluciones`;
CREATE TABLE `devoluciones` (
  `id_devolucion`   INT          NOT NULL AUTO_INCREMENT,
  `id_venta`        INT          DEFAULT NULL,
  `id_producto`     INT          DEFAULT NULL,
  `id_talla`        INT          DEFAULT NULL,
  `cantidad`        INT          DEFAULT 1,
  `motivo`          VARCHAR(255) DEFAULT NULL,
  `fecha_devolucion`DATETIME     DEFAULT CURRENT_TIMESTAMP,
  `id_empleado`     INT          DEFAULT NULL,
  PRIMARY KEY (`id_devolucion`),
  KEY `fk_dev_venta`    (`id_venta`),
  KEY `fk_dev_producto` (`id_producto`),
  KEY `fk_dev_talla`    (`id_talla`),
  KEY `fk_dev_empleado` (`id_empleado`),
  CONSTRAINT `fk_dev_venta`    FOREIGN KEY (`id_venta`)    REFERENCES `ventas`   (`id_venta`),
  CONSTRAINT `fk_dev_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`),
  CONSTRAINT `fk_dev_talla`    FOREIGN KEY (`id_talla`)    REFERENCES `tallas`   (`id_talla`),
  CONSTRAINT `fk_dev_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `empleados`(`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 15. AUDITORÍA DE PRODUCTOS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `auditoria_productos`;
CREATE TABLE `auditoria_productos` (
  `id_auditoria`        INT          NOT NULL AUTO_INCREMENT,
  `id_producto`         INT          DEFAULT NULL,
  `accion`              VARCHAR(50)  DEFAULT NULL COMMENT 'INSERT, UPDATE, DELETE',
  `valor_anterior`      TEXT,
  `valor_nuevo`         TEXT,
  `usuario_modificacion`VARCHAR(100) DEFAULT NULL,
  `fecha_modificacion`  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_auditoria`),
  KEY `fk_audit_prod` (`id_producto`),
  CONSTRAINT `fk_audit_prod` FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 16. AUDITORÍA DE INVENTARIO
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `auditoria_inventario`;
CREATE TABLE `auditoria_inventario` (
  `id_auditoria_inventario`INT          NOT NULL AUTO_INCREMENT,
  `id_producto`            INT          DEFAULT NULL,
  `id_talla`               INT          DEFAULT NULL,
  `stock_anterior`         INT          DEFAULT NULL,
  `stock_nuevo`            INT          DEFAULT NULL,
  `tipo_movimiento`        VARCHAR(50)  DEFAULT NULL COMMENT 'VENTA, COMPRA, DEVOLUCION, AJUSTE',
  `usuario_modificacion`   VARCHAR(100) DEFAULT NULL,
  `fecha_movimiento`       DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_auditoria_inventario`),
  KEY `fk_audit_inv_prod`  (`id_producto`),
  KEY `fk_audit_inv_talla` (`id_talla`),
  CONSTRAINT `fk_audit_inv_prod`  FOREIGN KEY (`id_producto`) REFERENCES `productos`(`id_producto`),
  CONSTRAINT `fk_audit_inv_talla` FOREIGN KEY (`id_talla`)    REFERENCES `tallas`   (`id_talla`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- 17. AUDITORÍA DE EMPLEADOS
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `auditoria_empleados`;
CREATE TABLE `auditoria_empleados` (
  `id_auditoria`        INT          NOT NULL AUTO_INCREMENT,
  `id_empleado`         INT          DEFAULT NULL,
  `campo_modificado`    VARCHAR(50)  DEFAULT NULL,
  `valor_anterior`      VARCHAR(255) DEFAULT NULL,
  `valor_nuevo`         VARCHAR(255) DEFAULT NULL,
  `usuario_modificacion`VARCHAR(100) DEFAULT NULL COMMENT 'Usuario que realizó el cambio (USER() o variable de sesión)',
  `fecha_modificacion`  DATETIME     DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_auditoria`),
  KEY `fk_audit_emp` (`id_empleado`),
  CONSTRAINT `fk_audit_emp` FOREIGN KEY (`id_empleado`) REFERENCES `empleados`(`id_empleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- DATOS DE PRUEBA
-- ============================================================

INSERT INTO `roles` (`nombre_rol`, `descripcion`) VALUES
  ('Administrador', 'Acceso total al sistema'),
  ('Vendedor',      'Acceso a ventas e inventario'),
  ('Almacenista',   'Acceso a compras e inventario');

INSERT INTO `empleados` (`nombre`, `apellido`, `puesto`, `usuario`, `contrasena_hash`, `estado`, `id_rol`) VALUES
  ('Kevin Manuel',    'Gomez Nava',       'Administrador', 'admin',       '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe',       'activo', 1),
  ('Jonathan Isaac',  'Salazar Rivera',   'Vendedor',      'vendedor',    '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe',    'activo', 2),
  ('Kevin Manuel',    'Gomez Nava',       'Almacenista',   'almacenista', '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe', 'activo', 3);

INSERT INTO `clientes` (`nombre`, `apellido`, `telefono`, `correo`, `direccion`) VALUES
  ('Carlos',  'Ramírez',   '5551234567', 'carlos.ramirez@email.com', 'Av. Insurgentes 100, CDMX'),
  ('Laura',   'González',  '5559876543', 'laura.gonzalez@email.com', 'Calle Reforma 45, CDMX'),
  ('Roberto', 'Hernández', '5554561234', 'roberto.hdz@email.com',    'Blvd. Atlixco 22, Puebla'),
  ('Ana',     'Martínez',  '5553214567', 'ana.martinez@email.com',   'Av. Juárez 88, Guadalajara'),
  ('Sofía',   'Torres',    '5556547890', 'sofia.torres@email.com',   'Calle 5 de Mayo 10, Monterrey');

INSERT INTO `proveedores` (`nombre_empresa`, `telefono`, `correo`, `direccion`) VALUES
  ('Distribuidora Calzado MX',  '5551112233', 'ventas@calzadomx.com',  'Polígono Industrial Norte, CDMX'),
  ('Importaciones Footwear SA', '5554445566', 'contacto@footwear.mx',  'Zona Industrial, Guadalajara'),
  ('Proveedora El Paso',        '5557778899', 'pedidos@elpaso.com.mx', 'Parque Industrial Sur, Monterrey');

INSERT INTO `marcas` (`nombre_marca`, `pais_origen`) VALUES
  ('Nike',   'Estados Unidos'),
  ('Adidas', 'Alemania'),
  ('Reebok', 'Reino Unido'),
  ('Vans',   'Estados Unidos'),
  ('Flexi',  'México'),
  ('Andrea', 'México');

INSERT INTO `categorias` (`nombre_categoria`, `descripcion`) VALUES
  ('Tenis',         'Calzado deportivo para entrenamiento y uso casual'),
  ('Botas',         'Calzado de caña alta para clima frío o trabajo'),
  ('Sandalias',     'Calzado abierto para temporada de calor'),
  ('Zapato formal', 'Calzado de vestir para oficina o eventos'),
  ('Mocasín',       'Calzado casual sin agujetas'),
  ('Huarache',      'Calzado artesanal mexicano');

INSERT INTO `tallas` (`numero_talla`, `sistema_talla`) VALUES
  ('22','MX'),('22.5','MX'),('23','MX'),('23.5','MX'),
  ('24','MX'),('24.5','MX'),('25','MX'),('25.5','MX'),
  ('26','MX'),('26.5','MX'),('27','MX'),('27.5','MX'),
  ('28','MX'),('28.5','MX'),('29','MX'),('30','MX'),
  ('4','US'),('4.5','US'),('5','US'),('5.5','US'),
  ('6','US'),('6.5','US'),('7','US'),('7.5','US'),
  ('8','US'),('8.5','US'),('9','US'),('9.5','US'),
  ('10','US'),('10.5','US'),('11','US'),('12','US'),
  ('36','EU'),('37','EU'),('38','EU'),('39','EU'),
  ('40','EU'),('41','EU'),('42','EU'),('43','EU'),
  ('44','EU'),('45','EU'),('46','EU');

INSERT INTO `productos` (`nombre_producto`, `descripcion`, `precio_compra`, `precio_venta`, `color`, `genero`, `id_categoria`, `id_marca`, `id_proveedor`) VALUES
  ('Air Max 90',        'Tenis clásico con cámara de aire',          780.00, 1299.00, 'Blanco/Negro', 'Unisex', 1, 1, 1),
  ('Stan Smith',        'Tenis de cuero liso minimalista',           650.00, 1099.00, 'Blanco/Verde', 'Unisex', 1, 2, 1),
  ('Classic Leather',   'Tenis retro de piel genuina',               550.00,  950.00, 'Blanco',       'Mujer',  1, 3, 2),
  ('Old Skool',         'Tenis skate icónico con raya lateral',      480.00,  849.00, 'Negro/Blanco', 'Unisex', 1, 4, 2),
  ('Bota Casual Flexi', 'Bota de cuero con suela antiderrapante',    700.00, 1199.00, 'Café',         'Hombre', 2, 5, 3),
  ('Sandalia Andrea',   'Sandalia con tiras ajustables',             250.00,  499.00, 'Nude',         'Mujer',  3, 6, 3),
  ('Zapato Oxford',     'Zapato formal de agujetas para oficina',    850.00, 1450.00, 'Negro',        'Hombre', 4, 5, 1),
  ('Mocasín Flexi',     'Mocasín de piel con plantilla anatómica',   620.00, 1050.00, 'Café claro',   'Hombre', 5, 5, 3),
  ('Huarache Artesanal','Huarache tejido a mano',                    300.00,  650.00, 'Natural',      'Unisex', 6, 6, 3),
  ('Ultraboost 22',     'Tenis de correr con suela Boost',           950.00, 1699.00, 'Gris/Azul',   'Hombre', 1, 2, 2);

UPDATE `productos`
SET `imagen` = 'assets/productos/tenis-default.png'
WHERE `id_categoria` = 1;

INSERT INTO `inventario` (`id_producto`, `id_talla`, `stock`, `stock_minimo`) VALUES
  (1,7,15,5),(1,8,12,5),(1,9,10,5),(1,10,8,5),
  (2,6,10,5),(2,7,14,5),(2,8,9,5),
  (3,3,20,5),(3,4,18,5),(3,5,15,5),
  (4,7,8,5),(4,8,11,5),(4,9,6,6),
  (5,9,10,3),(5,10,12,3),(5,11,7,3),
  (6,3,25,5),(6,4,22,5),(6,5,18,5),
  (7,9,6,3),(7,10,8,3),(7,11,5,5),
  (8,8,10,3),(8,9,9,3),(8,10,7,3),
  (9,5,30,5),(9,7,28,5),(9,9,25,5),
  (10,8,12,5),(10,9,10,5),(10,10,8,9);

INSERT INTO `ventas` (`fecha_venta`, `total_venta`, `id_empleado`, `id_cliente`) VALUES
  ('2026-05-01 10:30:00', 1299.00, 2, 1),
  ('2026-05-02 12:00:00', 1948.00, 2, 2),
  ('2026-05-03 09:15:00',  849.00, 2, NULL),
  ('2026-05-05 16:45:00', 2349.00, 2, 3),
  ('2026-05-07 11:00:00',  499.00, 2, 4),
  ('2026-05-10 14:30:00', 1699.00, 2, 5),
  ('2026-05-12 10:00:00', 1450.00, 2, NULL),
  ('2026-05-15 17:00:00', 1050.00, 2, 1);

INSERT INTO `detalle_venta` (`id_venta`, `id_producto`, `id_talla`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
  (1,1,7,1,1299.00,1299.00),
  (2,2,7,1,1099.00,1099.00),
  (2,3,4,1, 849.00, 849.00),
  (3,4,7,1, 849.00, 849.00),
  (4,5,10,1,1199.00,1199.00),
  (4,7,9,1,1150.00,1150.00),
  (5,6,4,1, 499.00, 499.00),
  (6,10,8,1,1699.00,1699.00),
  (7,7,10,1,1450.00,1450.00),
  (8,8,9,1,1050.00,1050.00);

INSERT INTO `compras` (`fecha_compra`, `total_compra`, `id_proveedor`) VALUES
  ('2026-04-10 09:00:00', 23400.00, 1),
  ('2026-04-15 10:30:00', 19450.00, 2),
  ('2026-04-20 11:00:00', 18500.00, 3);

INSERT INTO `detalle_compra` (`id_compra`, `id_producto`, `id_talla`, `cantidad`, `costo_unitario`, `subtotal`) VALUES
  (1,1,7,10,780.00,7800.00),
  (1,1,8,10,780.00,7800.00),
  (1,2,7,10,650.00,6500.00),
  (1,7,9,2, 650.00,1300.00),
  (2,4,7,15,480.00,7200.00),
  (2,10,8,10,950.00,9500.00),
  (2,3,4,5, 550.00,2750.00),
  (3,5,10,15,700.00,10500.00),
  (3,6,3,20,250.00,5000.00),
  (3,9,7,10,300.00,3000.00);

INSERT INTO `devoluciones` (`id_venta`, `id_producto`, `id_talla`, `cantidad`, `motivo`, `fecha_devolucion`, `id_empleado`) VALUES
  (3,4,7,1,'Talla incorrecta, cliente solicitó cambio','2026-05-04 10:00:00',2),
  (5,6,4,1,'Producto defectuoso, sandalia rota',       '2026-05-08 12:30:00',2);

-- ============================================================
-- VISTAS
-- ============================================================

CREATE OR REPLACE VIEW `v_stock_actual` AS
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
JOIN tallas    t ON i.id_talla    = t.id_talla;

CREATE OR REPLACE VIEW `v_ventas_por_producto` AS
SELECT
  p.id_producto,
  p.nombre_producto,
  SUM(dv.cantidad) AS total_unidades_vendidas,
  SUM(dv.subtotal) AS total_ingresos
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto
GROUP BY p.id_producto, p.nombre_producto;

CREATE OR REPLACE VIEW `v_ventas_detalle` AS
SELECT
  v.id_venta,
  v.fecha_venta,
  v.total_venta,
  CONCAT(e.nombre,' ',e.apellido) AS empleado,
  IFNULL(CONCAT(c.nombre,' ',c.apellido),'Venta anónima') AS cliente
FROM ventas v
JOIN empleados e ON v.id_empleado = e.id_empleado
LEFT JOIN clientes c ON v.id_cliente = c.id_cliente;

CREATE OR REPLACE VIEW `v_stock_bajo` AS
SELECT * FROM v_stock_actual WHERE estado_stock = 'Bajo';

-- ============================================================
-- TRIGGERS
-- ============================================================

DELIMITER $$

-- 1. Validar stock antes de venta
DROP TRIGGER IF EXISTS `trg_validar_stock_venta`$$
CREATE TRIGGER `trg_validar_stock_venta`
BEFORE INSERT ON `detalle_venta`
FOR EACH ROW
BEGIN
  DECLARE v_stock INT DEFAULT 0;
  SELECT stock INTO v_stock FROM inventario
  WHERE id_producto = NEW.id_producto AND id_talla = NEW.id_talla;
  IF v_stock IS NULL THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'No existe registro de inventario para este producto y talla.';
  END IF;
  IF NEW.cantidad > v_stock THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Stock insuficiente para completar la venta.';
  END IF;
END$$

-- 2. Bloquear venta con empleado inactivo
DROP TRIGGER IF EXISTS `trg_empleado_inactivo_venta`$$
CREATE TRIGGER `trg_empleado_inactivo_venta`
BEFORE INSERT ON `ventas`
FOR EACH ROW
BEGIN
  DECLARE v_estado VARCHAR(20);
  SELECT estado INTO v_estado FROM empleados WHERE id_empleado = NEW.id_empleado;
  IF v_estado <> 'activo' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'No se puede registrar una venta con un empleado inactivo.';
  END IF;
END$$

-- 3. Validar cantidad en devolución
DROP TRIGGER IF EXISTS `trg_validar_devolucion`$$
CREATE TRIGGER `trg_validar_devolucion`
BEFORE INSERT ON `devoluciones`
FOR EACH ROW
BEGIN
  DECLARE v_vendida  INT DEFAULT 0;
  DECLARE v_devuelta INT DEFAULT 0;
  SELECT COALESCE(SUM(cantidad),0) INTO v_vendida
  FROM detalle_venta
  WHERE id_venta=NEW.id_venta AND id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  IF v_vendida = 0 THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'El producto/talla no corresponde a esta venta.';
  END IF;
  SELECT COALESCE(SUM(cantidad),0) INTO v_devuelta
  FROM devoluciones
  WHERE id_venta=NEW.id_venta AND id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  IF NEW.cantidad > (v_vendida - v_devuelta) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'La cantidad a devolver supera lo permitido para esta venta.';
  END IF;
END$$

-- 4. Descontar inventario al vender
DROP TRIGGER IF EXISTS `trg_descontar_inventario`$$
CREATE TRIGGER `trg_descontar_inventario`
AFTER INSERT ON `detalle_venta`
FOR EACH ROW
BEGIN
  DECLARE v_ant INT;
  SELECT stock INTO v_ant FROM inventario
  WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  UPDATE inventario SET stock=stock-NEW.cantidad
  WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  INSERT INTO auditoria_inventario
    (id_producto,id_talla,stock_anterior,stock_nuevo,tipo_movimiento,usuario_modificacion)
  VALUES(NEW.id_producto,NEW.id_talla,v_ant,v_ant-NEW.cantidad,'VENTA','sistema');
END$$

-- 5. Aumentar inventario al comprar
DROP TRIGGER IF EXISTS `trg_aumentar_inventario`$$
CREATE TRIGGER `trg_aumentar_inventario`
AFTER INSERT ON `detalle_compra`
FOR EACH ROW
BEGIN
  DECLARE v_ant INT DEFAULT 0;
  SELECT stock INTO v_ant FROM inventario
  WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  IF v_ant IS NULL THEN
    INSERT INTO inventario(id_producto,id_talla,stock,stock_minimo)
    VALUES(NEW.id_producto,NEW.id_talla,NEW.cantidad,5);
    SET v_ant=0;
  ELSE
    UPDATE inventario SET stock=stock+NEW.cantidad
    WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  END IF;
  INSERT INTO auditoria_inventario
    (id_producto,id_talla,stock_anterior,stock_nuevo,tipo_movimiento,usuario_modificacion)
  VALUES(NEW.id_producto,NEW.id_talla,v_ant,v_ant+NEW.cantidad,'COMPRA','sistema');
END$$

-- 6. Restaurar inventario en devolución
DROP TRIGGER IF EXISTS `trg_devolucion_inventario`$$
CREATE TRIGGER `trg_devolucion_inventario`
AFTER INSERT ON `devoluciones`
FOR EACH ROW
BEGIN
  DECLARE v_ant INT;
  SELECT stock INTO v_ant FROM inventario
  WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  UPDATE inventario SET stock=stock+NEW.cantidad
  WHERE id_producto=NEW.id_producto AND id_talla=NEW.id_talla;
  INSERT INTO auditoria_inventario
    (id_producto,id_talla,stock_anterior,stock_nuevo,tipo_movimiento,usuario_modificacion)
  VALUES(NEW.id_producto,NEW.id_talla,v_ant,v_ant+NEW.cantidad,'DEVOLUCION','sistema');
END$$

-- 7. Recalcular total de venta - INSERT
DROP TRIGGER IF EXISTS `trg_actualizar_total_venta_insert`$$
CREATE TRIGGER `trg_actualizar_total_venta_insert`
AFTER INSERT ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=NEW.id_venta
  ) WHERE id_venta=NEW.id_venta;
END$$

-- 8. Recalcular total de venta - UPDATE
DROP TRIGGER IF EXISTS `trg_actualizar_total_venta_update`$$
CREATE TRIGGER `trg_actualizar_total_venta_update`
AFTER UPDATE ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=NEW.id_venta
  ) WHERE id_venta=NEW.id_venta;
END$$

-- 9. Recalcular total de venta - DELETE
DROP TRIGGER IF EXISTS `trg_actualizar_total_venta_delete`$$
CREATE TRIGGER `trg_actualizar_total_venta_delete`
AFTER DELETE ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=OLD.id_venta
  ) WHERE id_venta=OLD.id_venta;
END$$

-- 10. Recalcular total de compra - INSERT
DROP TRIGGER IF EXISTS `trg_actualizar_total_compra_insert`$$
CREATE TRIGGER `trg_actualizar_total_compra_insert`
AFTER INSERT ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=NEW.id_compra
  ) WHERE id_compra=NEW.id_compra;
END$$

-- 11. Recalcular total de compra - UPDATE
DROP TRIGGER IF EXISTS `trg_actualizar_total_compra_update`$$
CREATE TRIGGER `trg_actualizar_total_compra_update`
AFTER UPDATE ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=NEW.id_compra
  ) WHERE id_compra=NEW.id_compra;
END$$

-- 12. Recalcular total de compra - DELETE
DROP TRIGGER IF EXISTS `trg_actualizar_total_compra_delete`$$
CREATE TRIGGER `trg_actualizar_total_compra_delete`
AFTER DELETE ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=OLD.id_compra
  ) WHERE id_compra=OLD.id_compra;
END$$

-- 13. Auditar cambios en productos
DROP TRIGGER IF EXISTS `trg_auditoria_producto_update`$$
CREATE TRIGGER `trg_auditoria_producto_update`
AFTER UPDATE ON `productos`
FOR EACH ROW
BEGIN
  INSERT INTO auditoria_productos
    (id_producto,accion,valor_anterior,valor_nuevo,usuario_modificacion)
  VALUES(
    NEW.id_producto,'UPDATE',
    CONCAT('precio_compra:',OLD.precio_compra,'|precio_venta:',OLD.precio_venta),
    CONCAT('precio_compra:',NEW.precio_compra,'|precio_venta:',NEW.precio_venta),
    'sistema'
  );
END$$

-- 14. Auditar cambios en empleados
DROP TRIGGER IF EXISTS `trg_auditoria_empleado_update`$$
CREATE TRIGGER `trg_auditoria_empleado_update`
AFTER UPDATE ON `empleados`
FOR EACH ROW
BEGIN
  DECLARE v_usuario VARCHAR(100) DEFAULT USER();

  -- Cada campo se evalúa de forma independiente para registrar
  -- múltiples cambios realizados en un mismo UPDATE.

  IF OLD.usuario <> NEW.usuario THEN
    INSERT INTO auditoria_empleados
      (id_empleado, campo_modificado, valor_anterior, valor_nuevo, usuario_modificacion, fecha_modificacion)
    VALUES
      (NEW.id_empleado, 'usuario', OLD.usuario, NEW.usuario, v_usuario, NOW());
  END IF;

  IF OLD.contrasena_hash <> NEW.contrasena_hash THEN
    INSERT INTO auditoria_empleados
      (id_empleado, campo_modificado, valor_anterior, valor_nuevo, usuario_modificacion, fecha_modificacion)
    VALUES
      (NEW.id_empleado, 'contrasena_hash', '(hash anterior)', '(hash nuevo)', v_usuario, NOW());
  END IF;

  IF OLD.id_rol <> NEW.id_rol THEN
    INSERT INTO auditoria_empleados
      (id_empleado, campo_modificado, valor_anterior, valor_nuevo, usuario_modificacion, fecha_modificacion)
    VALUES
      (NEW.id_empleado, 'id_rol', CAST(OLD.id_rol AS CHAR), CAST(NEW.id_rol AS CHAR), v_usuario, NOW());
  END IF;

  IF OLD.estado <> NEW.estado THEN
    INSERT INTO auditoria_empleados
      (id_empleado, campo_modificado, valor_anterior, valor_nuevo, usuario_modificacion, fecha_modificacion)
    VALUES
      (NEW.id_empleado, 'estado', OLD.estado, NEW.estado, v_usuario, NOW());
  END IF;
END$$

DELIMITER ;

-- ============================================================
-- VALIDACIONES DE INTEGRIDAD
-- ============================================================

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

-- ============================================================
-- STORED PROCEDURES
-- ============================================================

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_ventas_por_periodo`$$
CREATE PROCEDURE `sp_ventas_por_periodo`(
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
END$$

DROP PROCEDURE IF EXISTS `sp_stock_bajo`$$
CREATE PROCEDURE `sp_stock_bajo`()
BEGIN
  SELECT * FROM v_stock_bajo ORDER BY stock ASC;
END$$

DELIMITER ;

-- ============================================================
-- FIN DEL SCRIPT
-- ============================================================
