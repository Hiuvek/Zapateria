-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: zapateria_proyecto
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `zapateria_proyecto`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `zapateria_proyecto` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `zapateria_proyecto`;

--
-- Table structure for table `auditoria_empleados`
--

DROP TABLE IF EXISTS `auditoria_empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditoria_empleados` (
  `id_auditoria` int(11) NOT NULL AUTO_INCREMENT,
  `id_empleado` int(11) DEFAULT NULL,
  `campo_modificado` varchar(50) DEFAULT NULL,
  `valor_anterior` varchar(255) DEFAULT NULL,
  `valor_nuevo` varchar(255) DEFAULT NULL,
  `usuario_modificacion` varchar(100) DEFAULT NULL COMMENT 'Usuario que realizó el cambio (USER() o variable de sesión)',
  `fecha_modificacion` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_auditoria`),
  KEY `fk_audit_emp` (`id_empleado`),
  CONSTRAINT `fk_audit_emp` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_empleados`
--

LOCK TABLES `auditoria_empleados` WRITE;
/*!40000 ALTER TABLE `auditoria_empleados` DISABLE KEYS */;
INSERT INTO `auditoria_empleados` VALUES (1,2,'usuario','jperez','vendedor','root@localhost','2026-06-03 17:11:50'),(2,2,'contrasena_hash','(hash anterior)','(hash nuevo)','root@localhost','2026-06-03 17:11:50'),(3,3,'usuario','mlopez','almacenista','root@localhost','2026-06-03 17:11:50'),(4,3,'contrasena_hash','(hash anterior)','(hash nuevo)','root@localhost','2026-06-03 17:11:50');
/*!40000 ALTER TABLE `auditoria_empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_inventario`
--

DROP TABLE IF EXISTS `auditoria_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditoria_inventario` (
  `id_auditoria_inventario` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) DEFAULT NULL,
  `id_talla` int(11) DEFAULT NULL,
  `stock_anterior` int(11) DEFAULT NULL,
  `stock_nuevo` int(11) DEFAULT NULL,
  `tipo_movimiento` varchar(50) DEFAULT NULL COMMENT 'VENTA, COMPRA, DEVOLUCION, AJUSTE',
  `usuario_modificacion` varchar(100) DEFAULT NULL,
  `fecha_movimiento` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_auditoria_inventario`),
  KEY `fk_audit_inv_prod` (`id_producto`),
  KEY `fk_audit_inv_talla` (`id_talla`),
  CONSTRAINT `fk_audit_inv_prod` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `fk_audit_inv_talla` FOREIGN KEY (`id_talla`) REFERENCES `tallas` (`id_talla`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_inventario`
--

LOCK TABLES `auditoria_inventario` WRITE;
/*!40000 ALTER TABLE `auditoria_inventario` DISABLE KEYS */;
INSERT INTO `auditoria_inventario` VALUES (1,1,7,15,27,'COMPRA','sistema','2026-06-06 08:25:15'),(2,2,7,14,24,'COMPRA','sistema','2026-06-06 08:25:15'),(3,7,9,6,14,'COMPRA','sistema','2026-06-06 08:25:15'),(4,4,7,8,20,'COMPRA','sistema','2026-06-06 08:25:15'),(5,10,8,12,22,'COMPRA','sistema','2026-06-06 08:25:15'),(6,3,4,18,27,'COMPRA','sistema','2026-06-06 08:25:15'),(7,5,10,12,22,'COMPRA','sistema','2026-06-06 08:25:15'),(8,6,4,22,36,'COMPRA','sistema','2026-06-06 08:25:15'),(9,9,7,28,40,'COMPRA','sistema','2026-06-06 08:25:15'),(10,1,9,10,18,'COMPRA','sistema','2026-06-06 08:25:15'),(11,2,8,9,17,'COMPRA','sistema','2026-06-06 08:25:15'),(12,8,9,9,19,'COMPRA','sistema','2026-06-06 08:25:15'),(13,10,9,10,22,'COMPRA','sistema','2026-06-06 08:25:15'),(14,4,8,11,19,'COMPRA','sistema','2026-06-06 08:25:15'),(15,3,5,15,23,'COMPRA','sistema','2026-06-06 08:25:15'),(16,6,3,25,41,'COMPRA','sistema','2026-06-06 08:25:15'),(17,5,11,7,15,'COMPRA','sistema','2026-06-06 08:25:15'),(18,9,9,25,35,'COMPRA','sistema','2026-06-06 08:25:15'),(19,7,10,8,14,'COMPRA','sistema','2026-06-06 08:25:15'),(20,1,10,8,16,'COMPRA','sistema','2026-06-06 08:25:15'),(21,2,6,10,18,'COMPRA','sistema','2026-06-06 08:25:15'),(22,1,7,27,26,'VENTA','sistema','2026-06-06 08:25:15'),(23,2,7,24,23,'VENTA','sistema','2026-06-06 08:25:15'),(24,3,4,27,26,'VENTA','sistema','2026-06-06 08:25:15'),(25,9,7,40,39,'VENTA','sistema','2026-06-06 08:25:15'),(26,8,9,19,18,'VENTA','sistema','2026-06-06 08:25:15'),(27,6,3,41,40,'VENTA','sistema','2026-06-06 08:25:15'),(28,10,9,22,21,'VENTA','sistema','2026-06-06 08:25:15'),(29,4,8,19,18,'VENTA','sistema','2026-06-06 08:25:15'),(30,5,11,15,14,'VENTA','sistema','2026-06-06 08:25:15'),(31,6,5,18,17,'VENTA','sistema','2026-06-06 08:25:15'),(32,1,10,16,15,'VENTA','sistema','2026-06-06 08:25:15'),(33,8,8,10,9,'VENTA','sistema','2026-06-06 08:25:15'),(34,2,6,18,17,'VENTA','sistema','2026-06-06 08:25:15'),(35,7,10,14,13,'VENTA','sistema','2026-06-06 08:25:15'),(36,4,9,6,5,'VENTA','sistema','2026-06-06 08:25:15'),(37,6,3,40,39,'VENTA','sistema','2026-06-06 08:25:15'),(38,9,7,39,38,'VENTA','sistema','2026-06-06 08:25:15'),(39,5,9,10,9,'VENTA','sistema','2026-06-06 08:25:15'),(40,2,7,23,22,'VENTA','sistema','2026-06-06 08:25:15'),(41,10,8,22,21,'VENTA','sistema','2026-06-06 08:25:15'),(42,6,4,36,34,'VENTA','sistema','2026-06-06 08:25:15'),(43,8,10,7,6,'VENTA','sistema','2026-06-06 08:25:15'),(44,1,7,26,25,'VENTA','sistema','2026-06-06 08:25:15'),(45,4,7,20,19,'VENTA','sistema','2026-06-06 08:25:15'),(46,2,8,17,16,'VENTA','sistema','2026-06-06 08:25:15'),(47,9,9,35,34,'VENTA','sistema','2026-06-06 08:25:15'),(48,7,9,14,13,'VENTA','sistema','2026-06-06 08:25:15'),(49,3,4,26,25,'VENTA','sistema','2026-06-06 08:25:15'),(50,9,7,38,39,'DEVOLUCION','sistema','2026-06-06 08:25:15'),(51,4,8,18,19,'DEVOLUCION','sistema','2026-06-06 08:25:15'),(52,7,10,13,14,'DEVOLUCION','sistema','2026-06-06 08:25:15'),(53,6,4,34,35,'DEVOLUCION','sistema','2026-06-06 08:25:15'),(54,4,7,19,18,'VENTA','sistema','2026-06-06 08:27:41'),(55,10,8,21,20,'VENTA','sistema','2026-06-06 08:27:41'),(56,6,4,35,33,'VENTA','sistema','2026-06-06 08:27:41'),(57,5,10,22,21,'VENTA','sistema','2026-06-06 08:27:41'),(58,7,9,13,12,'VENTA','sistema','2026-06-06 08:27:41'),(59,1,9,18,17,'VENTA','sistema','2026-06-06 08:27:41'),(60,2,8,16,14,'VENTA','sistema','2026-06-06 08:27:41'),(61,9,5,30,28,'VENTA','sistema','2026-06-06 08:27:41'),(62,3,5,23,22,'VENTA','sistema','2026-06-06 08:27:41'),(63,10,10,8,7,'VENTA','sistema','2026-06-06 08:27:41'),(64,1,8,12,10,'VENTA','sistema','2026-06-06 08:27:41'),(65,3,3,20,19,'VENTA','sistema','2026-06-06 08:27:41'),(66,7,11,5,4,'VENTA','sistema','2026-06-06 08:27:41'),(67,5,10,21,20,'VENTA','sistema','2026-06-06 08:27:41'),(68,10,9,21,19,'VENTA','sistema','2026-06-06 08:27:41'),(69,1,8,10,11,'DEVOLUCION','sistema','2026-06-06 08:27:41'),(70,10,9,19,20,'DEVOLUCION','sistema','2026-06-06 08:27:41'),(72,1,8,11,10,'VENTA','sistema','2026-06-06 08:48:01'),(73,6,3,39,38,'VENTA','sistema','2026-06-06 08:48:01'),(74,2,6,17,16,'VENTA','sistema','2026-06-06 08:48:01'),(75,9,5,28,27,'VENTA','sistema','2026-06-06 08:48:01'),(76,10,8,20,19,'VENTA','sistema','2026-06-06 08:48:01'),(77,4,7,18,17,'VENTA','sistema','2026-06-06 08:48:01'),(78,3,4,25,24,'VENTA','sistema','2026-06-06 08:48:01'),(79,6,4,33,31,'VENTA','sistema','2026-06-06 08:48:01'),(80,5,10,20,19,'VENTA','sistema','2026-06-06 08:48:01'),(81,7,10,14,13,'VENTA','sistema','2026-06-06 08:48:01'),(82,8,9,18,17,'VENTA','sistema','2026-06-06 08:48:01'),(83,9,7,39,38,'VENTA','sistema','2026-06-06 08:48:01'),(84,1,9,17,16,'VENTA','sistema','2026-06-06 08:48:01'),(85,2,7,22,21,'VENTA','sistema','2026-06-06 08:48:01'),(86,6,5,17,16,'VENTA','sistema','2026-06-06 08:48:01'),(87,10,9,20,19,'VENTA','sistema','2026-06-06 08:48:01'),(88,3,5,22,21,'VENTA','sistema','2026-06-06 08:48:01'),(89,4,8,19,18,'VENTA','sistema','2026-06-06 08:48:01'),(90,5,11,14,13,'VENTA','sistema','2026-06-06 08:48:01'),(91,1,10,15,14,'VENTA','sistema','2026-06-06 08:48:01'),(92,7,9,12,11,'VENTA','sistema','2026-06-06 08:48:01'),(93,9,9,34,32,'VENTA','sistema','2026-06-06 08:48:01'),(94,6,3,38,36,'VENTA','sistema','2026-06-06 08:48:01'),(95,2,8,14,13,'VENTA','sistema','2026-06-06 08:48:01'),(96,8,8,9,8,'VENTA','sistema','2026-06-06 08:48:01'),(97,10,8,19,18,'VENTA','sistema','2026-06-06 08:48:01'),(98,3,3,19,18,'VENTA','sistema','2026-06-06 08:48:01'),(99,9,7,38,37,'VENTA','sistema','2026-06-06 08:48:01'),(100,1,7,25,24,'VENTA','sistema','2026-06-06 08:48:01'),(101,4,7,17,16,'VENTA','sistema','2026-06-06 08:48:01'),(102,6,4,31,30,'VENTA','sistema','2026-06-06 08:48:01'),(103,5,10,19,18,'VENTA','sistema','2026-06-06 08:48:01'),(104,7,10,13,12,'VENTA','sistema','2026-06-06 08:48:01'),(105,8,9,17,16,'VENTA','sistema','2026-06-06 08:48:01'),(106,2,6,16,15,'VENTA','sistema','2026-06-06 08:48:01'),(107,9,5,27,26,'VENTA','sistema','2026-06-06 08:48:01'),(108,10,9,19,18,'VENTA','sistema','2026-06-06 08:48:01'),(109,1,8,10,9,'VENTA','sistema','2026-06-06 08:48:01'),(110,6,3,36,34,'VENTA','sistema','2026-06-06 08:48:01');
/*!40000 ALTER TABLE `auditoria_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auditoria_productos`
--

DROP TABLE IF EXISTS `auditoria_productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `auditoria_productos` (
  `id_auditoria` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) DEFAULT NULL,
  `accion` varchar(50) DEFAULT NULL COMMENT 'INSERT, UPDATE, DELETE',
  `valor_anterior` text DEFAULT NULL,
  `valor_nuevo` text DEFAULT NULL,
  `usuario_modificacion` varchar(100) DEFAULT NULL,
  `fecha_modificacion` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_auditoria`),
  KEY `fk_audit_prod` (`id_producto`),
  CONSTRAINT `fk_audit_prod` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auditoria_productos`
--

LOCK TABLES `auditoria_productos` WRITE;
/*!40000 ALTER TABLE `auditoria_productos` DISABLE KEYS */;
INSERT INTO `auditoria_productos` VALUES (1,1,'UPDATE','precio_compra:780.00|precio_venta:1299.00','precio_compra:780.00|precio_venta:1299.00','sistema','2026-06-03 13:47:08'),(2,4,'UPDATE','precio_compra:480.00|precio_venta:849.00','precio_compra:480.00|precio_venta:849.00','sistema','2026-06-03 13:47:08'),(3,5,'UPDATE','precio_compra:700.00|precio_venta:1199.00','precio_compra:700.00|precio_venta:1199.00','sistema','2026-06-03 13:47:08'),(4,8,'UPDATE','precio_compra:620.00|precio_venta:1050.00','precio_compra:620.00|precio_venta:1050.00','sistema','2026-06-03 13:47:08'),(5,1,'UPDATE','precio_compra:780.00|precio_venta:1299.00','precio_compra:780.00|precio_venta:1299.00','sistema','2026-06-03 13:47:08'),(6,2,'UPDATE','precio_compra:650.00|precio_venta:1099.00','precio_compra:650.00|precio_venta:1099.00','sistema','2026-06-03 13:47:08'),(7,3,'UPDATE','precio_compra:550.00|precio_venta:950.00','precio_compra:550.00|precio_venta:950.00','sistema','2026-06-03 13:47:08'),(8,4,'UPDATE','precio_compra:480.00|precio_venta:849.00','precio_compra:480.00|precio_venta:849.00','sistema','2026-06-03 13:47:08'),(9,10,'UPDATE','precio_compra:950.00|precio_venta:1699.00','precio_compra:950.00|precio_venta:1699.00','sistema','2026-06-03 13:47:08'),(10,1,'UPDATE','precio_compra:780.00|precio_venta:1299.00','precio_compra:780.00|precio_venta:1299.00','sistema','2026-06-03 14:06:48'),(11,4,'UPDATE','precio_compra:480.00|precio_venta:849.00','precio_compra:480.00|precio_venta:849.00','sistema','2026-06-03 14:06:48'),(12,5,'UPDATE','precio_compra:700.00|precio_venta:1199.00','precio_compra:700.00|precio_venta:1199.00','sistema','2026-06-03 14:06:48'),(13,8,'UPDATE','precio_compra:620.00|precio_venta:1050.00','precio_compra:620.00|precio_venta:1050.00','sistema','2026-06-03 14:06:48'),(14,1,'UPDATE','precio_compra:780.00|precio_venta:1299.00','precio_compra:780.00|precio_venta:1299.00','sistema','2026-06-03 14:06:48'),(15,2,'UPDATE','precio_compra:650.00|precio_venta:1099.00','precio_compra:650.00|precio_venta:1099.00','sistema','2026-06-03 14:06:48'),(16,3,'UPDATE','precio_compra:550.00|precio_venta:950.00','precio_compra:550.00|precio_venta:950.00','sistema','2026-06-03 14:06:48'),(17,4,'UPDATE','precio_compra:480.00|precio_venta:849.00','precio_compra:480.00|precio_venta:849.00','sistema','2026-06-03 14:06:48'),(18,10,'UPDATE','precio_compra:950.00|precio_venta:1699.00','precio_compra:950.00|precio_venta:1699.00','sistema','2026-06-03 14:06:48'),(19,1,'UPDATE','precio_compra:780.00|precio_venta:1299.00','precio_compra:780.00|precio_venta:1299.00','sistema','2026-06-06 08:23:12'),(20,2,'UPDATE','precio_compra:650.00|precio_venta:1099.00','precio_compra:650.00|precio_venta:1099.00','sistema','2026-06-06 08:23:12'),(21,3,'UPDATE','precio_compra:550.00|precio_venta:950.00','precio_compra:550.00|precio_venta:950.00','sistema','2026-06-06 08:23:12'),(22,4,'UPDATE','precio_compra:480.00|precio_venta:849.00','precio_compra:480.00|precio_venta:849.00','sistema','2026-06-06 08:23:12'),(23,5,'UPDATE','precio_compra:700.00|precio_venta:1199.00','precio_compra:700.00|precio_venta:1199.00','sistema','2026-06-06 08:23:12'),(24,6,'UPDATE','precio_compra:250.00|precio_venta:499.00','precio_compra:250.00|precio_venta:499.00','sistema','2026-06-06 08:23:12'),(25,7,'UPDATE','precio_compra:850.00|precio_venta:1450.00','precio_compra:850.00|precio_venta:1450.00','sistema','2026-06-06 08:23:12'),(26,8,'UPDATE','precio_compra:620.00|precio_venta:1050.00','precio_compra:620.00|precio_venta:1050.00','sistema','2026-06-06 08:23:12'),(27,9,'UPDATE','precio_compra:300.00|precio_venta:650.00','precio_compra:300.00|precio_venta:650.00','sistema','2026-06-06 08:23:12'),(28,10,'UPDATE','precio_compra:950.00|precio_venta:1699.00','precio_compra:950.00|precio_venta:1699.00','sistema','2026-06-06 08:23:12');
/*!40000 ALTER TABLE `auditoria_productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categorias` (
  `id_categoria` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_categoria` varchar(100) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_categoria`),
  CONSTRAINT `chk_categoria_nombre` CHECK (`nombre_categoria` is not null and trim(`nombre_categoria`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Tenis','Calzado deportivo para entrenamiento y uso casual'),(2,'Botas','Calzado de caña alta para clima frío o trabajo'),(3,'Sandalias','Calzado abierto para temporada de calor'),(4,'Zapato formal','Calzado de vestir para oficina o eventos'),(5,'Mocasín','Calzado casual sin agujetas'),(6,'Huarache','Calzado artesanal mexicano');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id_cliente`),
  CONSTRAINT `chk_cliente_nombre` CHECK (`nombre` is not null and trim(`nombre`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'Carlos','Ramírez','5551234567','carlos.ramirez@email.com','Av. Insurgentes 100, CDMX','2026-06-02 23:22:48'),(2,'Laura','González','5559876543','laura.gonzalez@email.com','Calle Reforma 45, CDMX','2026-06-02 23:22:48'),(3,'Roberto','Hernández','5554561234','roberto.hdz@email.com','Blvd. Atlixco 22, Puebla','2026-06-02 23:22:48'),(4,'Ana','Martínez','5553214567','ana.martinez@email.com','Av. Juárez 88, Guadalajara','2026-06-02 23:22:48'),(5,'Sofía','Torres','5556547890','sofia.torres@email.com','Calle 5 de Mayo 10, Monterrey','2026-06-02 23:22:48');
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `compras` (
  `id_compra` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_compra` datetime DEFAULT current_timestamp(),
  `total_compra` decimal(10,2) DEFAULT 0.00,
  `id_proveedor` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_compra`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`),
  CONSTRAINT `chk_compra_total` CHECK (`total_compra` >= 0),
  CONSTRAINT `chk_compra_requeridos` CHECK (`id_proveedor` is not null and `total_compra` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras`
--

LOCK TABLES `compras` WRITE;
/*!40000 ALTER TABLE `compras` DISABLE KEYS */;
INSERT INTO `compras` VALUES (1,'2026-04-10 09:00:00',23400.00,1),(2,'2026-04-15 10:30:00',19450.00,2),(3,'2026-04-20 11:00:00',18500.00,3),(4,'2026-05-02 08:45:00',22660.00,1),(5,'2026-05-09 09:20:00',20210.00,2),(6,'2026-05-18 10:10:00',14100.00,3),(7,'2026-05-27 08:55:00',17640.00,1),(8,'2026-06-04 09:30:00',19640.00,2),(9,'2026-06-13 10:05:00',12600.00,3),(10,'2026-06-19 08:40:00',16540.00,1);
/*!40000 ALTER TABLE `compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_compra`
--

DROP TABLE IF EXISTS `detalle_compra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_compra` (
  `id_detalle_compra` int(11) NOT NULL AUTO_INCREMENT,
  `id_compra` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_talla` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `costo_unitario` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_compra`),
  KEY `id_compra` (`id_compra`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla` (`id_talla`),
  CONSTRAINT `detalle_compra_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compras` (`id_compra`),
  CONSTRAINT `detalle_compra_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `detalle_compra_ibfk_3` FOREIGN KEY (`id_talla`) REFERENCES `tallas` (`id_talla`),
  CONSTRAINT `chk_detalle_compra_cantidad` CHECK (`cantidad` > 0),
  CONSTRAINT `chk_detalle_compra_costo` CHECK (`costo_unitario` >= 0),
  CONSTRAINT `chk_detalle_compra_subtotal` CHECK (`subtotal` >= 0),
  CONSTRAINT `chk_detalle_compra_requeridos` CHECK (`id_compra` is not null and `id_producto` is not null and `id_talla` is not null and `cantidad` is not null and `costo_unitario` is not null and `subtotal` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_compra`
--

LOCK TABLES `detalle_compra` WRITE;
/*!40000 ALTER TABLE `detalle_compra` DISABLE KEYS */;
INSERT INTO `detalle_compra` VALUES (1,1,1,7,10,780.00,7800.00),(2,1,1,8,10,780.00,7800.00),(3,1,2,7,10,650.00,6500.00),(4,1,7,9,2,650.00,1300.00),(5,2,4,7,15,480.00,7200.00),(6,2,10,8,10,950.00,9500.00),(7,2,3,4,5,550.00,2750.00),(8,3,5,10,15,700.00,10500.00),(9,3,6,3,20,250.00,5000.00),(10,3,9,7,10,300.00,3000.00),(11,4,1,7,12,780.00,9360.00),(12,4,2,7,10,650.00,6500.00),(13,4,7,9,8,850.00,6800.00),(14,5,4,7,12,480.00,5760.00),(15,5,10,8,10,950.00,9500.00),(16,5,3,4,9,550.00,4950.00),(17,6,5,10,10,700.00,7000.00),(18,6,6,4,14,250.00,3500.00),(19,6,9,7,12,300.00,3600.00),(20,7,1,9,8,780.00,6240.00),(21,7,2,8,8,650.00,5200.00),(22,7,8,9,10,620.00,6200.00),(23,8,10,9,12,950.00,11400.00),(24,8,4,8,8,480.00,3840.00),(25,8,3,5,8,550.00,4400.00),(26,9,6,3,16,250.00,4000.00),(27,9,5,11,8,700.00,5600.00),(28,9,9,9,10,300.00,3000.00),(29,10,7,10,6,850.00,5100.00),(30,10,1,10,8,780.00,6240.00),(31,10,2,6,8,650.00,5200.00);
/*!40000 ALTER TABLE `detalle_compra` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_aumentar_inventario`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_compra_insert`
AFTER INSERT ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=NEW.id_compra
  ) WHERE id_compra=NEW.id_compra;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_compra_update`
AFTER UPDATE ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=NEW.id_compra
  ) WHERE id_compra=NEW.id_compra;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_compra_delete`
AFTER DELETE ON `detalle_compra`
FOR EACH ROW
BEGIN
  UPDATE compras SET total_compra=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_compra WHERE id_compra=OLD.id_compra
  ) WHERE id_compra=OLD.id_compra;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `detalle_venta` (
  `id_detalle_venta` int(11) NOT NULL AUTO_INCREMENT,
  `id_venta` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_talla` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT NULL,
  `precio_unitario` decimal(10,2) DEFAULT NULL,
  `subtotal` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id_detalle_venta`),
  KEY `id_venta` (`id_venta`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla` (`id_talla`),
  CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`),
  CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `detalle_venta_ibfk_3` FOREIGN KEY (`id_talla`) REFERENCES `tallas` (`id_talla`),
  CONSTRAINT `chk_detalle_venta_cantidad` CHECK (`cantidad` > 0),
  CONSTRAINT `chk_detalle_venta_precio` CHECK (`precio_unitario` >= 0),
  CONSTRAINT `chk_detalle_venta_subtotal` CHECK (`subtotal` >= 0),
  CONSTRAINT `chk_detalle_venta_requeridos` CHECK (`id_venta` is not null and `id_producto` is not null and `id_talla` is not null and `cantidad` is not null and `precio_unitario` is not null and `subtotal` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=118 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` VALUES (1,1,1,7,1,1299.00,1299.00),(2,2,2,7,1,1099.00,1099.00),(3,2,3,4,1,849.00,849.00),(4,3,4,7,1,849.00,849.00),(5,4,5,10,1,1199.00,1199.00),(6,4,7,9,1,1150.00,1150.00),(7,5,6,4,1,499.00,499.00),(8,6,10,8,1,1699.00,1699.00),(9,7,7,10,1,1450.00,1450.00),(10,8,8,9,1,1050.00,1050.00),(11,9,1,7,1,1299.00,1299.00),(12,9,2,7,1,1099.00,1099.00),(13,13,3,4,1,950.00,950.00),(14,13,9,7,1,650.00,650.00),(15,16,8,9,1,1050.00,1050.00),(16,16,6,3,1,499.00,499.00),(17,19,10,9,1,1699.00,1699.00),(18,19,4,8,1,849.00,849.00),(19,21,5,11,1,1199.00,1199.00),(20,21,6,5,1,499.00,499.00),(21,23,1,10,1,1299.00,1299.00),(22,23,8,8,1,1050.00,1050.00),(23,24,2,6,1,1099.00,1099.00),(24,24,7,10,1,1450.00,1450.00),(25,26,4,9,1,849.00,849.00),(26,26,6,3,1,499.00,499.00),(27,28,9,7,1,650.00,650.00),(28,28,5,9,1,1199.00,1199.00),(29,30,2,7,1,1099.00,1099.00),(30,30,10,8,1,1699.00,1699.00),(31,32,6,4,2,499.00,998.00),(32,32,8,10,1,1050.00,1050.00),(33,33,1,7,1,1299.00,1299.00),(34,33,4,7,1,849.00,849.00),(35,36,2,8,1,1099.00,1099.00),(36,36,9,9,1,650.00,650.00),(37,37,7,9,1,1450.00,1450.00),(38,37,3,4,1,950.00,950.00),(39,10,4,7,1,849.00,849.00),(40,11,10,8,1,1699.00,1699.00),(41,12,6,4,2,499.00,998.00),(42,14,5,10,1,1199.00,1199.00),(43,15,7,9,1,1450.00,1450.00),(44,17,1,9,1,1299.00,1299.00),(45,18,2,8,2,1099.00,2198.00),(46,20,9,5,2,650.00,1300.00),(47,22,3,5,1,950.00,950.00),(48,25,10,10,1,1699.00,1699.00),(49,27,1,8,2,1299.00,2598.00),(50,29,3,3,1,950.00,950.00),(51,31,7,11,1,1450.00,1450.00),(52,34,5,10,1,1199.00,1199.00),(53,35,10,9,2,1699.00,3398.00),(55,38,1,8,1,1299.00,1299.00),(56,38,6,3,1,499.00,499.00),(57,39,2,6,1,1099.00,1099.00),(58,40,9,5,1,650.00,650.00),(59,40,10,8,1,1699.00,1699.00),(60,41,4,7,1,849.00,849.00),(61,42,3,4,1,950.00,950.00),(62,42,6,4,2,499.00,998.00),(63,43,5,10,1,1199.00,1199.00),(64,44,7,10,1,1450.00,1450.00),(65,45,8,9,1,1050.00,1050.00),(66,45,9,7,1,650.00,650.00),(67,46,1,9,1,1299.00,1299.00),(68,47,2,7,1,1099.00,1099.00),(69,47,6,5,1,499.00,499.00),(70,48,10,9,1,1699.00,1699.00),(71,49,3,5,1,950.00,950.00),(72,49,4,8,1,849.00,849.00),(73,50,5,11,1,1199.00,1199.00),(74,51,1,10,1,1299.00,1299.00),(75,51,7,9,1,1450.00,1450.00),(76,52,9,9,2,650.00,1300.00),(77,53,6,3,2,499.00,998.00),(78,54,2,8,1,1099.00,1099.00),(79,54,8,8,1,1050.00,1050.00),(80,55,10,8,1,1699.00,1699.00),(81,56,3,3,1,950.00,950.00),(82,56,9,7,1,650.00,650.00),(83,57,1,7,1,1299.00,1299.00),(84,58,4,7,1,849.00,849.00),(85,58,6,4,1,499.00,499.00),(86,59,5,10,1,1199.00,1199.00),(87,60,7,10,1,1450.00,1450.00),(88,60,8,9,1,1050.00,1050.00),(89,61,2,6,1,1099.00,1099.00),(90,62,9,5,1,650.00,650.00),(91,62,10,9,1,1699.00,1699.00),(92,63,1,8,1,1299.00,1299.00),(93,63,6,3,2,499.00,998.00);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validar_stock_venta`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_descontar_inventario`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_venta_insert`
AFTER INSERT ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=NEW.id_venta
  ) WHERE id_venta=NEW.id_venta;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_venta_update`
AFTER UPDATE ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=NEW.id_venta
  ) WHERE id_venta=NEW.id_venta;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_actualizar_total_venta_delete`
AFTER DELETE ON `detalle_venta`
FOR EACH ROW
BEGIN
  UPDATE ventas SET total_venta=(
    SELECT COALESCE(SUM(subtotal),0) FROM detalle_venta WHERE id_venta=OLD.id_venta
  ) WHERE id_venta=OLD.id_venta;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `devoluciones`
--

DROP TABLE IF EXISTS `devoluciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `devoluciones` (
  `id_devolucion` int(11) NOT NULL AUTO_INCREMENT,
  `id_venta` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL,
  `id_talla` int(11) DEFAULT NULL,
  `cantidad` int(11) DEFAULT 1,
  `motivo` varchar(255) DEFAULT NULL,
  `fecha_devolucion` datetime DEFAULT current_timestamp(),
  `id_empleado` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_devolucion`),
  KEY `fk_dev_venta` (`id_venta`),
  KEY `fk_dev_producto` (`id_producto`),
  KEY `fk_dev_talla` (`id_talla`),
  KEY `fk_dev_empleado` (`id_empleado`),
  CONSTRAINT `fk_dev_empleado` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`),
  CONSTRAINT `fk_dev_producto` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `fk_dev_talla` FOREIGN KEY (`id_talla`) REFERENCES `tallas` (`id_talla`),
  CONSTRAINT `fk_dev_venta` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id_venta`),
  CONSTRAINT `chk_devolucion_cantidad` CHECK (`cantidad` > 0),
  CONSTRAINT `chk_devolucion_requeridos` CHECK (`id_venta` is not null and `id_producto` is not null and `id_talla` is not null and `cantidad` is not null and `id_empleado` is not null and `motivo` is not null and trim(`motivo`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `devoluciones`
--

LOCK TABLES `devoluciones` WRITE;
/*!40000 ALTER TABLE `devoluciones` DISABLE KEYS */;
INSERT INTO `devoluciones` VALUES (1,3,4,7,1,'Talla incorrecta, cliente solicitó cambio','2026-05-04 10:00:00',2),(2,5,6,4,1,'Producto defectuoso, sandalia rota','2026-05-08 12:30:00',2),(3,13,9,7,1,'Cambio por ajuste de talla','2026-05-12 10:15:00',2),(4,19,4,8,1,'Cliente solicitó cambio de modelo','2026-05-21 11:10:00',2),(5,24,7,10,1,'Molestia en empeine','2026-05-31 12:40:00',2),(6,32,6,4,1,'Defecto en correa','2026-06-16 16:20:00',2),(7,27,1,8,1,'Cambio por talla incorrecta','2026-06-06 09:55:00',2),(8,35,10,9,1,'Cliente prefirió otro color','2026-06-20 19:00:00',2);
/*!40000 ALTER TABLE `devoluciones` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_validar_devolucion`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_devolucion_inventario`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleados` (
  `id_empleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `apellido` varchar(100) DEFAULT NULL,
  `puesto` varchar(100) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `contrasena_hash` varchar(255) DEFAULT NULL COMMENT 'Guardar hash bcrypt/argon2, nunca texto plano',
  `fecha_registro` datetime DEFAULT current_timestamp(),
  `estado` enum('activo','inactivo') DEFAULT 'activo',
  `id_rol` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_empleado`),
  UNIQUE KEY `usuario` (`usuario`),
  KEY `fk_empleado_rol` (`id_rol`),
  CONSTRAINT `fk_empleado_rol` FOREIGN KEY (`id_rol`) REFERENCES `roles` (`id_rol`),
  CONSTRAINT `chk_empleado_requeridos` CHECK (`nombre` is not null and trim(`nombre`) <> '' and `apellido` is not null and trim(`apellido`) <> '' and `puesto` is not null and trim(`puesto`) <> '' and `usuario` is not null and trim(`usuario`) <> '' and `contrasena_hash` is not null and `id_rol` is not null and `estado` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'Kevin Manuel','Gomez Nava','Administrador','admin','$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe','2026-06-02 23:22:48','activo',1),(2,'Jonathan Isaac','Salazar Rivera','Vendedor','vendedor','$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe','2026-06-02 23:22:48','activo',2),(3,'Kevin Manuel','Gomez Nava','Almacenista','almacenista','$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe','2026-06-02 23:22:48','activo',3),(4,'Jonathan Isaac','Salazar Rivera','Gerente','gerente','$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe','2026-06-02 23:23:02','activo',4),(5,'Kevin Manuel','Gomez Nava','Vendedor','vendedor_kevin','$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe','2026-06-06 08:47:12','activo',2);
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_auditoria_empleado_update`
AFTER UPDATE ON `empleados`
FOR EACH ROW
BEGIN
  DECLARE v_usuario VARCHAR(100) DEFAULT USER();

  
  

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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `inventario`
--

DROP TABLE IF EXISTS `inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `inventario` (
  `id_inventario` int(11) NOT NULL AUTO_INCREMENT,
  `id_producto` int(11) DEFAULT NULL,
  `id_talla` int(11) DEFAULT NULL,
  `stock` int(11) DEFAULT 0,
  `stock_minimo` int(11) DEFAULT 5,
  `ultima_actualizacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_inventario`),
  UNIQUE KEY `uq_producto_talla` (`id_producto`,`id_talla`),
  KEY `id_producto` (`id_producto`),
  KEY `id_talla` (`id_talla`),
  CONSTRAINT `inventario_ibfk_1` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id_producto`),
  CONSTRAINT `inventario_ibfk_2` FOREIGN KEY (`id_talla`) REFERENCES `tallas` (`id_talla`),
  CONSTRAINT `chk_inventario_stock` CHECK (`stock` >= 0),
  CONSTRAINT `chk_inventario_minimo` CHECK (`stock_minimo` >= 0),
  CONSTRAINT `chk_inventario_requeridos` CHECK (`id_producto` is not null and `id_talla` is not null and `stock` is not null and `stock_minimo` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventario`
--

LOCK TABLES `inventario` WRITE;
/*!40000 ALTER TABLE `inventario` DISABLE KEYS */;
INSERT INTO `inventario` VALUES (1,1,7,24,5,'2026-06-06 08:48:01'),(2,1,8,9,5,'2026-06-06 08:48:01'),(3,1,9,16,5,'2026-06-06 08:48:01'),(4,1,10,14,5,'2026-06-06 08:48:01'),(5,2,6,15,5,'2026-06-06 08:48:01'),(6,2,7,21,5,'2026-06-06 08:48:01'),(7,2,8,13,5,'2026-06-06 08:48:01'),(8,3,3,18,5,'2026-06-06 08:48:01'),(9,3,4,24,5,'2026-06-06 08:48:01'),(10,3,5,21,5,'2026-06-06 08:48:01'),(11,4,7,16,5,'2026-06-06 08:48:01'),(12,4,8,18,5,'2026-06-06 08:48:01'),(13,4,9,5,6,'2026-06-06 08:25:15'),(14,5,9,9,3,'2026-06-06 08:25:15'),(15,5,10,18,3,'2026-06-06 08:48:01'),(16,5,11,13,3,'2026-06-06 08:48:01'),(17,6,3,34,5,'2026-06-06 08:48:01'),(18,6,4,30,5,'2026-06-06 08:48:01'),(19,6,5,16,5,'2026-06-06 08:48:01'),(20,7,9,11,3,'2026-06-06 08:48:01'),(21,7,10,12,3,'2026-06-06 08:48:01'),(22,7,11,4,5,'2026-06-06 08:27:41'),(23,8,8,8,3,'2026-06-06 08:48:01'),(24,8,9,16,3,'2026-06-06 08:48:01'),(25,8,10,6,3,'2026-06-06 08:25:15'),(26,9,5,26,5,'2026-06-06 08:48:01'),(27,9,7,37,5,'2026-06-06 08:48:01'),(28,9,9,32,5,'2026-06-06 08:48:01'),(29,10,8,18,5,'2026-06-06 08:48:01'),(30,10,9,18,5,'2026-06-06 08:48:01'),(31,10,10,7,9,'2026-06-06 08:27:41');
/*!40000 ALTER TABLE `inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `marcas`
--

DROP TABLE IF EXISTS `marcas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `marcas` (
  `id_marca` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_marca` varchar(100) DEFAULT NULL,
  `pais_origen` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_marca`),
  CONSTRAINT `chk_marca_nombre` CHECK (`nombre_marca` is not null and trim(`nombre_marca`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `marcas`
--

LOCK TABLES `marcas` WRITE;
/*!40000 ALTER TABLE `marcas` DISABLE KEYS */;
INSERT INTO `marcas` VALUES (1,'Nike','Estados Unidos'),(2,'Adidas','Alemania'),(3,'Reebok','Reino Unido'),(4,'Vans','Estados Unidos'),(5,'Flexi','México'),(6,'Andrea','México');
/*!40000 ALTER TABLE `marcas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `productos` (
  `id_producto` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_producto` varchar(150) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `precio_compra` decimal(10,2) DEFAULT NULL,
  `precio_venta` decimal(10,2) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `genero` enum('Hombre','Mujer','Unisex','Niño','Niña') DEFAULT NULL,
  `id_categoria` int(11) DEFAULT NULL,
  `id_marca` int(11) DEFAULT NULL,
  `id_proveedor` int(11) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT current_timestamp(),
  `imagen` varchar(255) DEFAULT NULL COMMENT 'Ruta relativa: uploads/productos/archivo.jpg',
  `ultima_modificacion` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_marca` (`id_marca`),
  KEY `id_proveedor` (`id_proveedor`),
  CONSTRAINT `productos_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `productos_ibfk_2` FOREIGN KEY (`id_marca`) REFERENCES `marcas` (`id_marca`),
  CONSTRAINT `productos_ibfk_3` FOREIGN KEY (`id_proveedor`) REFERENCES `proveedores` (`id_proveedor`),
  CONSTRAINT `chk_producto_precio_compra` CHECK (`precio_compra` >= 0),
  CONSTRAINT `chk_producto_precio_venta` CHECK (`precio_venta` >= 0),
  CONSTRAINT `chk_producto_requeridos` CHECK (`nombre_producto` is not null and trim(`nombre_producto`) <> '' and `precio_compra` is not null and `precio_venta` is not null and `genero` is not null and `id_categoria` is not null and `id_marca` is not null and `id_proveedor` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,'Air Max 90','Tenis clásico con cámara de aire',780.00,1299.00,'Blanco/Negro','Unisex',1,1,1,'2026-06-02 23:22:48','assets/productos/modelos/air-max-90.png','2026-06-06 08:23:12'),(2,'Stan Smith','Tenis de cuero liso minimalista',650.00,1099.00,'Blanco/Verde','Unisex',1,2,1,'2026-06-02 23:22:48','assets/productos/modelos/stan-smith.png','2026-06-06 08:23:12'),(3,'Classic Leather','Tenis retro de piel genuina',550.00,950.00,'Blanco','Mujer',1,3,2,'2026-06-02 23:22:48','assets/productos/modelos/classic-leather.png','2026-06-06 08:23:12'),(4,'Old Skool','Tenis skate icónico con raya lateral',480.00,849.00,'Negro/Blanco','Unisex',1,4,2,'2026-06-02 23:22:48','assets/productos/modelos/old-skool.png','2026-06-06 08:23:12'),(5,'Bota Casual Flexi','Bota de cuero con suela antiderrapante',700.00,1199.00,'Café','Hombre',2,5,3,'2026-06-02 23:22:48','assets/productos/modelos/bota-casual-flexi.png','2026-06-06 08:23:12'),(6,'Sandalia Andrea','Sandalia con tiras ajustables',250.00,499.00,'Nude','Mujer',3,6,3,'2026-06-02 23:22:48','assets/productos/modelos/sandalia-andrea.png','2026-06-06 08:23:12'),(7,'Zapato Oxford','Zapato formal de agujetas para oficina',850.00,1450.00,'Negro','Hombre',4,5,1,'2026-06-02 23:22:48','assets/productos/modelos/zapato-oxford.png','2026-06-06 08:23:12'),(8,'Mocasín Flexi','Mocasín de piel con plantilla anatómica',620.00,1050.00,'Café claro','Hombre',5,5,3,'2026-06-02 23:22:48','assets/productos/modelos/mocasin-flexi.png','2026-06-06 08:23:12'),(9,'Huarache Artesanal','Huarache tejido a mano',300.00,650.00,'Natural','Unisex',6,6,3,'2026-06-02 23:22:48','assets/productos/modelos/huarache-artesanal.png','2026-06-06 08:23:12'),(10,'Ultraboost 22','Tenis de correr con suela Boost',950.00,1699.00,'Gris/Azul','Hombre',1,2,2,'2026-06-02 23:22:48','assets/productos/modelos/ultraboost-22.png','2026-06-06 08:23:12');
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_auditoria_producto_update`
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
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proveedores` (
  `id_proveedor` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_empresa` varchar(150) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `direccion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_proveedor`),
  CONSTRAINT `chk_proveedor_nombre` CHECK (`nombre_empresa` is not null and trim(`nombre_empresa`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'Distribuidora Calzado MX','5551112233','ventas@calzadomx.com','Polígono Industrial Norte, CDMX'),(2,'Importaciones Footwear SA','5554445566','contacto@footwear.mx','Zona Industrial, Guadalajara'),(3,'Proveedora El Paso','5557778899','pedidos@elpaso.com.mx','Parque Industrial Sur, Monterrey');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id_rol` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_rol` varchar(50) NOT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','Acceso total al sistema'),(2,'Vendedor','Acceso a ventas e inventario'),(3,'Almacenista','Acceso a compras e inventario'),(4,'Gerente','Acceso a reportes y supervisión');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tallas`
--

DROP TABLE IF EXISTS `tallas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tallas` (
  `id_talla` int(11) NOT NULL AUTO_INCREMENT,
  `numero_talla` varchar(10) DEFAULT NULL,
  `sistema_talla` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_talla`),
  CONSTRAINT `chk_talla_requeridos` CHECK (`numero_talla` is not null and trim(`numero_talla`) <> '' and `sistema_talla` is not null and trim(`sistema_talla`) <> '')
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallas`
--

LOCK TABLES `tallas` WRITE;
/*!40000 ALTER TABLE `tallas` DISABLE KEYS */;
INSERT INTO `tallas` VALUES (1,'22','MX'),(2,'22.5','MX'),(3,'23','MX'),(4,'23.5','MX'),(5,'24','MX'),(6,'24.5','MX'),(7,'25','MX'),(8,'25.5','MX'),(9,'26','MX'),(10,'26.5','MX'),(11,'27','MX'),(12,'27.5','MX'),(13,'28','MX'),(14,'28.5','MX'),(15,'29','MX'),(16,'30','MX'),(17,'4','US'),(18,'4.5','US'),(19,'5','US'),(20,'5.5','US'),(21,'6','US'),(22,'6.5','US'),(23,'7','US'),(24,'7.5','US'),(25,'8','US'),(26,'8.5','US'),(27,'9','US'),(28,'9.5','US'),(29,'10','US'),(30,'10.5','US'),(31,'11','US'),(32,'12','US'),(33,'36','EU'),(34,'37','EU'),(35,'38','EU'),(36,'39','EU'),(37,'40','EU'),(38,'41','EU'),(39,'42','EU'),(40,'43','EU'),(41,'44','EU'),(42,'45','EU'),(43,'46','EU');
/*!40000 ALTER TABLE `tallas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `v_stock_actual`
--

DROP TABLE IF EXISTS `v_stock_actual`;
/*!50001 DROP VIEW IF EXISTS `v_stock_actual`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_stock_actual` AS SELECT
 1 AS `id_producto`,
  1 AS `nombre_producto`,
  1 AS `color`,
  1 AS `genero`,
  1 AS `numero_talla`,
  1 AS `sistema_talla`,
  1 AS `stock`,
  1 AS `stock_minimo`,
  1 AS `estado_stock` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_stock_bajo`
--

DROP TABLE IF EXISTS `v_stock_bajo`;
/*!50001 DROP VIEW IF EXISTS `v_stock_bajo`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_stock_bajo` AS SELECT
 1 AS `id_producto`,
  1 AS `nombre_producto`,
  1 AS `color`,
  1 AS `genero`,
  1 AS `numero_talla`,
  1 AS `sistema_talla`,
  1 AS `stock`,
  1 AS `stock_minimo`,
  1 AS `estado_stock` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_ventas_detalle`
--

DROP TABLE IF EXISTS `v_ventas_detalle`;
/*!50001 DROP VIEW IF EXISTS `v_ventas_detalle`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_ventas_detalle` AS SELECT
 1 AS `id_venta`,
  1 AS `fecha_venta`,
  1 AS `total_venta`,
  1 AS `empleado`,
  1 AS `cliente` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `v_ventas_por_producto`
--

DROP TABLE IF EXISTS `v_ventas_por_producto`;
/*!50001 DROP VIEW IF EXISTS `v_ventas_por_producto`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_ventas_por_producto` AS SELECT
 1 AS `id_producto`,
  1 AS `nombre_producto`,
  1 AS `total_unidades_vendidas`,
  1 AS `total_ingresos` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ventas` (
  `id_venta` int(11) NOT NULL AUTO_INCREMENT,
  `fecha_venta` datetime DEFAULT current_timestamp(),
  `total_venta` decimal(10,2) DEFAULT 0.00,
  `id_empleado` int(11) DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL COMMENT 'NULL = venta anónima',
  PRIMARY KEY (`id_venta`),
  KEY `fk_empleado_venta` (`id_empleado`),
  KEY `fk_cliente_venta` (`id_cliente`),
  CONSTRAINT `fk_cliente_venta` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id_cliente`),
  CONSTRAINT `fk_empleado_venta` FOREIGN KEY (`id_empleado`) REFERENCES `empleados` (`id_empleado`),
  CONSTRAINT `chk_venta_total` CHECK (`total_venta` >= 0),
  CONSTRAINT `chk_venta_requeridos` CHECK (`id_empleado` is not null and `total_venta` is not null)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,'2026-05-01 10:30:00',1299.00,2,1),(2,'2026-05-02 12:00:00',1948.00,2,2),(3,'2026-05-03 09:15:00',849.00,2,NULL),(4,'2026-05-05 16:45:00',2349.00,2,3),(5,'2026-05-07 11:00:00',499.00,2,4),(6,'2026-05-10 14:30:00',1699.00,2,5),(7,'2026-05-12 10:00:00',1450.00,2,NULL),(8,'2026-05-15 17:00:00',1050.00,2,1),(9,'2026-05-02 17:30:00',2398.00,2,2),(10,'2026-05-04 13:10:00',849.00,2,3),(11,'2026-05-06 18:20:00',1699.00,2,1),(12,'2026-05-08 11:45:00',998.00,2,4),(13,'2026-05-09 16:30:00',1600.00,2,5),(14,'2026-05-11 12:25:00',1199.00,2,2),(15,'2026-05-13 19:05:00',1450.00,2,NULL),(16,'2026-05-14 10:40:00',1549.00,2,3),(17,'2026-05-16 15:15:00',1299.00,2,1),(18,'2026-05-18 17:00:00',2198.00,2,4),(19,'2026-05-20 12:50:00',2548.00,2,5),(20,'2026-05-22 18:10:00',1300.00,2,1),(21,'2026-05-24 14:20:00',1698.00,2,2),(22,'2026-05-26 09:35:00',950.00,2,3),(23,'2026-05-28 16:05:00',2349.00,2,NULL),(24,'2026-05-30 19:25:00',2549.00,2,4),(25,'2026-06-01 11:10:00',1699.00,2,5),(26,'2026-06-03 13:45:00',1348.00,2,1),(27,'2026-06-05 18:30:00',2598.00,2,2),(28,'2026-06-07 12:05:00',1849.00,2,3),(29,'2026-06-09 17:40:00',950.00,2,4),(30,'2026-06-11 10:15:00',2798.00,2,5),(31,'2026-06-13 16:50:00',1450.00,2,NULL),(32,'2026-06-15 14:00:00',2048.00,2,1),(33,'2026-06-17 19:10:00',2148.00,2,2),(34,'2026-06-18 12:35:00',1199.00,2,3),(35,'2026-06-19 18:45:00',3398.00,2,4),(36,'2026-06-20 10:30:00',1749.00,2,5),(37,'2026-06-20 17:20:00',2400.00,2,NULL),(38,'2026-05-01 18:40:00',1798.00,5,1),(39,'2026-05-03 16:20:00',1099.00,5,2),(40,'2026-05-05 19:15:00',2349.00,5,3),(41,'2026-05-07 18:05:00',849.00,5,4),(42,'2026-05-09 13:40:00',1948.00,5,5),(43,'2026-05-11 18:35:00',1199.00,5,NULL),(44,'2026-05-13 11:25:00',1450.00,5,1),(45,'2026-05-15 19:30:00',1700.00,5,2),(46,'2026-05-17 14:45:00',1299.00,5,3),(47,'2026-05-19 18:00:00',1598.00,5,4),(48,'2026-05-21 12:15:00',1699.00,5,5),(49,'2026-05-23 17:50:00',1799.00,5,NULL),(50,'2026-05-25 13:05:00',1199.00,5,1),(51,'2026-05-27 18:25:00',2749.00,5,2),(52,'2026-05-29 19:10:00',1300.00,5,3),(53,'2026-05-31 16:35:00',998.00,5,4),(54,'2026-06-02 12:50:00',2149.00,5,5),(55,'2026-06-04 18:45:00',1699.00,5,NULL),(56,'2026-06-06 13:30:00',1600.00,5,1),(57,'2026-06-08 19:00:00',1299.00,5,2),(58,'2026-06-10 11:40:00',1348.00,5,3),(59,'2026-06-12 17:15:00',1199.00,5,4),(60,'2026-06-14 14:05:00',2500.00,5,5),(61,'2026-06-16 18:55:00',1099.00,5,NULL),(62,'2026-06-18 16:10:00',2349.00,5,1),(63,'2026-06-20 12:05:00',2297.00,5,2);
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = cp850 */ ;
/*!50003 SET character_set_results = cp850 */ ;
/*!50003 SET collation_connection  = cp850_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_empleado_inactivo_venta`
BEFORE INSERT ON `ventas`
FOR EACH ROW
BEGIN
  DECLARE v_estado VARCHAR(20);
  SELECT estado INTO v_estado FROM empleados WHERE id_empleado = NEW.id_empleado;
  IF v_estado <> 'activo' THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'No se puede registrar una venta con un empleado inactivo.';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping events for database 'zapateria_proyecto'
--

--
-- Dumping routines for database 'zapateria_proyecto'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_stock_bajo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_stock_bajo`()
BEGIN
  SELECT * FROM v_stock_bajo ORDER BY stock ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ventas_por_periodo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ventas_por_periodo`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `zapateria_proyecto`
--

USE `zapateria_proyecto`;

--
-- Final view structure for view `v_stock_actual`
--

/*!50001 DROP VIEW IF EXISTS `v_stock_actual`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stock_actual` AS select `p`.`id_producto` AS `id_producto`,`p`.`nombre_producto` AS `nombre_producto`,`p`.`color` AS `color`,`p`.`genero` AS `genero`,`t`.`numero_talla` AS `numero_talla`,`t`.`sistema_talla` AS `sistema_talla`,`i`.`stock` AS `stock`,`i`.`stock_minimo` AS `stock_minimo`,case when `i`.`stock` <= `i`.`stock_minimo` then 'Bajo' else 'Normal' end AS `estado_stock` from ((`inventario` `i` join `productos` `p` on(`i`.`id_producto` = `p`.`id_producto`)) join `tallas` `t` on(`i`.`id_talla` = `t`.`id_talla`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_stock_bajo`
--

/*!50001 DROP VIEW IF EXISTS `v_stock_bajo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_stock_bajo` AS select `v_stock_actual`.`id_producto` AS `id_producto`,`v_stock_actual`.`nombre_producto` AS `nombre_producto`,`v_stock_actual`.`color` AS `color`,`v_stock_actual`.`genero` AS `genero`,`v_stock_actual`.`numero_talla` AS `numero_talla`,`v_stock_actual`.`sistema_talla` AS `sistema_talla`,`v_stock_actual`.`stock` AS `stock`,`v_stock_actual`.`stock_minimo` AS `stock_minimo`,`v_stock_actual`.`estado_stock` AS `estado_stock` from `v_stock_actual` where `v_stock_actual`.`estado_stock` = 'Bajo' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ventas_detalle`
--

/*!50001 DROP VIEW IF EXISTS `v_ventas_detalle`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ventas_detalle` AS select `v`.`id_venta` AS `id_venta`,`v`.`fecha_venta` AS `fecha_venta`,`v`.`total_venta` AS `total_venta`,concat(`e`.`nombre`,' ',`e`.`apellido`) AS `empleado`,ifnull(concat(`c`.`nombre`,' ',`c`.`apellido`),'Venta anónima') AS `cliente` from ((`ventas` `v` join `empleados` `e` on(`v`.`id_empleado` = `e`.`id_empleado`)) left join `clientes` `c` on(`v`.`id_cliente` = `c`.`id_cliente`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ventas_por_producto`
--

/*!50001 DROP VIEW IF EXISTS `v_ventas_por_producto`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = cp850 */;
/*!50001 SET character_set_results     = cp850 */;
/*!50001 SET collation_connection      = cp850_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ventas_por_producto` AS select `p`.`id_producto` AS `id_producto`,`p`.`nombre_producto` AS `nombre_producto`,sum(`dv`.`cantidad`) AS `total_unidades_vendidas`,sum(`dv`.`subtotal`) AS `total_ingresos` from (`detalle_venta` `dv` join `productos` `p` on(`dv`.`id_producto` = `p`.`id_producto`)) group by `p`.`id_producto`,`p`.`nombre_producto` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-06  8:48:46
