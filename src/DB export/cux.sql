/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.7-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: cux
-- ------------------------------------------------------
-- Server version	11.4.7-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `aluasigna`
--

DROP TABLE IF EXISTS `aluasigna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `aluasigna` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cuenta` int(11) DEFAULT NULL,
  `clave` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cuenta` (`cuenta`),
  KEY `clave` (`clave`),
  CONSTRAINT `aluasigna_ibfk_1` FOREIGN KEY (`cuenta`) REFERENCES `alumnos` (`cuenta`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `aluasigna_ibfk_2` FOREIGN KEY (`clave`) REFERENCES `asignatura` (`clave`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aluasigna`
--

LOCK TABLES `aluasigna` WRITE;
/*!40000 ALTER TABLE `aluasigna` DISABLE KEYS */;
/*!40000 ALTER TABLE `aluasigna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alumnos`
--

DROP TABLE IF EXISTS `alumnos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumnos` (
  `cuenta` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `paterno` varchar(100) DEFAULT NULL,
  `materno` varchar(100) DEFAULT NULL,
  `fechaNac` date DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `celular` bigint(20) DEFAULT NULL,
  `codigo` int(11) DEFAULT NULL,
  PRIMARY KEY (`cuenta`),
  KEY `codigo` (`codigo`),
  CONSTRAINT `alumnos_ibfk_1` FOREIGN KEY (`codigo`) REFERENCES `carrera` (`codigo`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumnos`
--

LOCK TABLES `alumnos` WRITE;
/*!40000 ALTER TABLE `alumnos` DISABLE KEYS */;
INSERT INTO `alumnos` VALUES
(1,'Marilyn','Manson','M','1970-08-01','mmm@gmail.com',558746331,1),
(99,'Juanito','aa','a','2025-08-01','iuhkjdvbs@gmail.com',51631511,3),
(99999,'James','Stark','Cruch','1999-08-10','hkdjbgs@gmail.com',8874531,2);
/*!40000 ALTER TABLE `alumnos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `asignatura`
--

DROP TABLE IF EXISTS `asignatura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asignatura` (
  `clave` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `creditos` tinyint(4) DEFAULT NULL,
  `horas` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`clave`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asignatura`
--

LOCK TABLES `asignatura` WRITE;
/*!40000 ALTER TABLE `asignatura` DISABLE KEYS */;
INSERT INTO `asignatura` VALUES
(1,'Prueba99999',4,6),
(2,'Ciencia de los datos',8,13),
(3,'Big data',4,40),
(4,'Prueba 2',3,7),
(6,'Historia',3,2),
(7,'Desarrollo de Software',5,30),
(8,'Inglés',7,40),
(9,'Base de datos',7,22);
/*!40000 ALTER TABLE `asignatura` ENABLE KEYS */;
UNLOCK TABLES;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger agrega_asignatura
after insert on asignatura
for each row
insert into audi_asigna(
nomNue, creNue, hNue,
usuario, modificado, accion, clave)
values(
new.nombre, new.creditos, new.horas,
user(), now(), 'Agregado', new.clave) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger modifica_asignatura
after update on asignatura
for each row
insert into audi_asigna(
nomAnt, creAnt, hAnt,
nomNue, creNue, hNue,
usuario, modificado, accion, clave)
values(
old.nombre, old.creditos, old.horas,
new.nombre, new.creditos, new.horas,
user(), now(), 'Actualizado', new.clave) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger elimina_asignatura
after delete on asignatura
for each row
insert into audi_asigna(
nomAnt, creAnt, hAnt,
usuario, modificado, accion, clave)
values(
old.nombre, old.creditos, old.horas,
user(), now(), 'Eliminado', old.clave) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;

--
-- Table structure for table `audi_asigna`
--

DROP TABLE IF EXISTS `audi_asigna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `audi_asigna` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomAnt` varchar(100) DEFAULT NULL,
  `creAnt` tinyint(4) DEFAULT NULL,
  `hAnt` tinyint(4) DEFAULT NULL,
  `nomNue` varchar(100) DEFAULT NULL,
  `creNue` tinyint(4) DEFAULT NULL,
  `hNue` tinyint(4) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `modificado` datetime DEFAULT NULL,
  `accion` varchar(15) DEFAULT NULL,
  `clave` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audi_asigna`
--

LOCK TABLES `audi_asigna` WRITE;
/*!40000 ALTER TABLE `audi_asigna` DISABLE KEYS */;
INSERT INTO `audi_asigna` VALUES
(1,NULL,NULL,NULL,'Historia',3,2,'root@localhost','2025-07-12 12:21:07','Agregado',6),
(2,NULL,NULL,NULL,'Desarrollo de Software',5,30,'root@localhost','2025-07-12 12:21:07','Agregado',7),
(3,'Big data',10,40,'Mineria de datos',10,5,'root@localhost','2025-07-12 12:23:21','Actualizado',1),
(4,'Big data',4,40,NULL,NULL,NULL,'root@localhost','2025-07-12 12:24:26','Eliminado',4),
(5,NULL,NULL,NULL,'DB',10,40,'pamela@localhost','2025-07-12 13:06:37','Agregado',9),
(6,NULL,NULL,NULL,'Algebra',4,6,'root@localhost','2025-08-08 18:50:51','Agregado',2),
(7,'Algebra',4,6,'Álgebra Avanzada',5,5,'root@localhost','2025-08-08 18:56:18','Actualizado',2),
(8,'Mineria de datos',10,5,NULL,NULL,NULL,'root@localhost','2025-08-08 18:57:39','Eliminado',1),
(9,NULL,NULL,NULL,'Ejemplo',8,6,'root@localhost','2025-08-09 09:41:22','Agregado',20),
(10,NULL,NULL,NULL,'Docker',10,8,'root@localhost','2025-08-09 09:42:44','Agregado',15),
(11,'Álgebra Avanzada',5,5,'Ciencia de datos',13,10,'root@localhost','2025-08-09 09:51:27','Actualizado',2),
(12,'Ejemplo',8,6,NULL,NULL,NULL,'root@localhost','2025-08-09 09:51:43','Eliminado',20),
(13,'Ciencia de datos',13,10,'Ciencia de los datos',13,10,'root@localhost','2025-08-09 09:52:09','Actualizado',2),
(14,'Ciencia de los datos',13,10,'Ciencia de los datos',8,13,'root@localhost','2025-08-09 09:52:33','Actualizado',2),
(15,'Ciencia de los datos',8,13,'Ciencia de los datos',8,13,'root@localhost','2025-08-09 11:18:14','Actualizado',2),
(16,NULL,NULL,NULL,'Programación',4,20,'root@localhost','2025-08-15 18:50:15','Agregado',0),
(17,NULL,NULL,NULL,'Prueba',3,7,'root@localhost','2025-08-15 19:51:39','Agregado',1),
(18,NULL,NULL,NULL,'Prueba 2',3,7,'root@localhost','2025-08-15 19:51:53','Agregado',4),
(19,'Programación',4,20,NULL,NULL,NULL,'root@localhost','2025-08-16 11:22:15','Eliminado',0),
(20,'DB',10,40,'Base de datos',7,22,'root@localhost','2025-08-16 11:23:19','Actualizado',9),
(21,NULL,NULL,NULL,'InglÃ©s',7,40,'root@localhost','2025-08-17 13:34:25','Agregado',8),
(22,NULL,NULL,NULL,'BD',6,2,'root@localhost','2025-08-17 14:26:46','Agregado',10),
(23,NULL,NULL,NULL,'Prueba',8,4,'root@localhost','2025-08-22 19:19:41','Agregado',9999),
(24,'Prueba',3,7,'Prueb000',5,4,'root@localhost','2025-08-22 19:40:40','Actualizado',1),
(25,'Prueb000',5,4,'Prueba',8,8,'root@localhost','2025-08-22 19:41:09','Actualizado',1),
(26,'Prueba',8,8,'Prueba0000',8,8,'root@localhost','2025-08-22 19:43:21','Actualizado',1),
(27,'Prueba0000',8,8,'Prueba0000',4,6,'root@localhost','2025-08-22 19:44:05','Actualizado',1),
(28,'Prueba0000',4,6,'Prueba99999',4,6,'root@localhost','2025-08-22 19:44:12','Actualizado',1),
(29,'Prueba',8,4,NULL,NULL,NULL,'root@localhost','2025-08-23 00:37:58','Eliminado',9999),
(30,'Docker',10,8,NULL,NULL,NULL,'root@localhost','2025-08-23 00:38:06','Eliminado',15),
(31,'BD',6,2,NULL,NULL,NULL,'root@localhost','2025-08-23 00:38:17','Eliminado',10),
(32,'InglÃ©s',7,40,'InglÃ©s',7,40,'root@localhost','2026-07-01 13:49:23','Actualizado',8),
(33,'InglÃ©s',7,40,'Inglés',7,40,'root@localhost','2026-07-01 13:57:44','Actualizado',8);
/*!40000 ALTER TABLE `audi_asigna` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audi_carrera`
--

DROP TABLE IF EXISTS `audi_carrera`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `audi_carrera` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nomAnt` varchar(100) DEFAULT NULL,
  `nomNue` varchar(100) DEFAULT NULL,
  `usuario` varchar(100) DEFAULT NULL,
  `modificado` datetime DEFAULT NULL,
  `accion` varchar(15) DEFAULT NULL,
  `codigo` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audi_carrera`
--

LOCK TABLES `audi_carrera` WRITE;
/*!40000 ALTER TABLE `audi_carrera` DISABLE KEYS */;
INSERT INTO `audi_carrera` VALUES
(1,NULL,'LEN','root@localhost','2025-07-12 12:50:53','Agregado',7),
(2,'LEN',NULL,'root@localhost','2025-07-12 12:55:14','Eliminado',7),
(3,'ICO','INGENIERIA EN COMPUTACION','root@localhost','2025-07-12 12:59:56','Actualizado',1),
(4,NULL,'Prueba','root@localhost','2025-08-10 03:05:10','Agregado',3),
(5,'Prueba','LDE','root@localhost','2025-08-10 03:07:19','Actualizado',3),
(6,NULL,'Prueba 2','root@localhost','2025-08-10 03:08:57','Agregado',4),
(7,'Prueba 2',NULL,'root@localhost','2025-08-10 03:11:30','Eliminado',4),
(8,NULL,'LDI','root@localhost','2025-08-11 19:09:35','Agregado',4),
(9,'LDI','Diseño Lndustrial','root@localhost','2025-08-11 19:10:34','Actualizado',4),
(10,'Diseño Lndustrial','DISEÑO INDUSTRIAL','root@localhost','2025-08-11 19:11:02','Actualizado',4),
(11,NULL,'BD','root@localhost','2025-08-22 18:05:41','Agregado',5),
(12,NULL,'Prueba','root@localhost','2025-08-22 23:28:37','Agregado',6),
(13,'BD','Base de datos III','root@localhost','2025-08-22 23:32:08','Actualizado',5),
(14,'Base de datos III','Bases de datos III','root@localhost','2025-08-22 23:32:21','Actualizado',5),
(15,'INGENIERIA EN COMPUTACION','IngenierÃ­a en ComputaciÃ³n','root@localhost','2025-08-22 23:33:28','Actualizado',1),
(16,'IngenierÃ­a en ComputaciÃ³n','INGENIERIA EN COMPUTACION','root@localhost','2025-08-22 23:33:47','Actualizado',1),
(17,'Prueba',NULL,'root@localhost','2025-08-23 00:31:12','Eliminado',6);
/*!40000 ALTER TABLE `audi_carrera` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carrera`
--

DROP TABLE IF EXISTS `carrera`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `carrera` (
  `codigo` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carrera`
--

LOCK TABLES `carrera` WRITE;
/*!40000 ALTER TABLE `carrera` DISABLE KEYS */;
INSERT INTO `carrera` VALUES
(1,'INGENIERIA EN COMPUTACION'),
(2,'LIA'),
(3,'LDE'),
(4,'DISEÑO INDUSTRIAL'),
(5,'Bases de datos III');
/*!40000 ALTER TABLE `carrera` ENABLE KEYS */;
UNLOCK TABLES;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger agrega_carrera
after insert on carrera
for each row
insert into audi_carrera(
nomNue,
usuario, modificado, accion, codigo)
values(
new.nombre,
user(), now(), 'Agregado', new.codigo) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger modifica_carrera
after update on carrera
for each row
insert into audi_carrera(
nomAnt,
nomNue,
usuario, modificado, accion, codigo)
values(
old.nombre,
new.nombre,
user(), now(), 'Actualizado', new.codigo) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;
ALTER DATABASE `cux` CHARACTER SET latin1 COLLATE latin1_swedish_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 trigger elimina_carrera
after delete on carrera
for each row
insert into audi_carrera(
nomAnt,
usuario, modificado, accion, codigo)
values(
old.nombre,
user(), now(), 'Eliminado', old.codigo) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `cux` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;

--
-- Table structure for table `grupo`
--

DROP TABLE IF EXISTS `grupo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `grupo` (
  `idgrupo` int(11) NOT NULL,
  `nombre` varchar(100) DEFAULT NULL,
  `turno` varchar(20) DEFAULT NULL,
  `cantidad` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`idgrupo`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupo`
--

LOCK TABLES `grupo` WRITE;
/*!40000 ALTER TABLE `grupo` DISABLE KEYS */;
INSERT INTO `grupo` VALUES
(2,'Diplomado THCAD','Matutino',27);
/*!40000 ALTER TABLE `grupo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profesor`
--

DROP TABLE IF EXISTS `profesor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `profesor` (
  `idprofesor` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  `paterno` varchar(100) DEFAULT NULL,
  `edad` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`idprofesor`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profesor`
--

LOCK TABLES `profesor` WRITE;
/*!40000 ALTER TABLE `profesor` DISABLE KEYS */;
INSERT INTO `profesor` VALUES
(1,'Ricardo','Bucio',35),
(2,'Laura','Lopez',30),
(3,'Juan','Macias',29);
/*!40000 ALTER TABLE `profesor` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-07-03 15:26:30
