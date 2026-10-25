-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: db_ventas
-- ------------------------------------------------------
-- Server version	8.4.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id_admin` int NOT NULL,
  PRIMARY KEY (`id_admin`),
  CONSTRAINT `fk_admin_usuario` FOREIGN KEY (`id_admin`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1);
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Dulces'),(2,'Cítricas'),(3,'Tropicales');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `id_tipo_documento` int NOT NULL,
  `nombre` varchar(255) DEFAULT NULL,
  `segundo_nombre` varchar(255) DEFAULT NULL,
  `apellido_pat` varchar(255) DEFAULT NULL,
  `apellido_mat` varchar(255) DEFAULT NULL,
  `razon_social` varchar(255) DEFAULT NULL,
  `domicilio_fiscal` varchar(255) DEFAULT NULL,
  `fecha_registro` datetime DEFAULT CURRENT_TIMESTAMP,
  `numero_documento` varchar(20) NOT NULL,
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `uk_cliente_documento` (`id_tipo_documento`,`numero_documento`),
  KEY `fk_tipodoc` (`id_tipo_documento`),
  CONSTRAINT `fk_tipodoc` FOREIGN KEY (`id_tipo_documento`) REFERENCES `tipo_documento` (`id_tipo_documento`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,3,'KEIKO SOFIA',NULL,'FUJIMORI','HIGUCHI',NULL,NULL,'2026-10-22 18:53:21','10001088'),(2,4,NULL,NULL,NULL,NULL,'TIENDAS POR DEPARTAMENTO RIPLEY S.A.C.',NULL,'2026-10-22 19:03:49','20337564373'),(3,3,'Daniel',NULL,'Guerrero',NULL,NULL,NULL,'2026-10-24 21:53:14','71865407');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_nota_credito`
--

DROP TABLE IF EXISTS `detalle_nota_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_nota_credito` (
  `id_detalle_nota` int NOT NULL AUTO_INCREMENT,
  `id_nota_credito` int NOT NULL,
  `id_producto` int NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_detalle_nota`),
  KEY `idx_dnc_nota_credito` (`id_nota_credito`),
  KEY `idx_dnc_producto` (`id_producto`),
  CONSTRAINT `fk_dnc_nota_credito` FOREIGN KEY (`id_nota_credito`) REFERENCES `nota_credito` (`id_nota_credito`),
  CONSTRAINT `fk_dnc_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_nota_credito`
--

LOCK TABLES `detalle_nota_credito` WRITE;
/*!40000 ALTER TABLE `detalle_nota_credito` DISABLE KEYS */;
/*!40000 ALTER TABLE `detalle_nota_credito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detalle_venta`
--

DROP TABLE IF EXISTS `detalle_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detalle_venta` (
  `id_detalle` int NOT NULL AUTO_INCREMENT,
  `cantidad` decimal(10,2) NOT NULL,
  `precio_fijo` decimal(10,2) NOT NULL,
  `id_venta` int DEFAULT NULL,
  `id_producto` int DEFAULT NULL,
  PRIMARY KEY (`id_detalle`),
  KEY `id_venta` (`id_venta`),
  KEY `id_producto` (`id_producto`),
  CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`),
  CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`)
) ENGINE=InnoDB AUTO_INCREMENT=525 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detalle_venta`
--

LOCK TABLES `detalle_venta` WRITE;
/*!40000 ALTER TABLE `detalle_venta` DISABLE KEYS */;
INSERT INTO `detalle_venta` VALUES (1,4.00,10.00,1,13),(2,5.00,5.00,2,15),(3,1.00,6.00,2,17),(4,1.00,12.50,3,20),(5,3.00,6.00,3,2),(6,7.00,15.00,3,8),(7,5.00,6.00,4,2),(8,7.00,5.50,5,1),(9,3.00,12.00,5,3),(10,1.00,8.00,6,10),(11,3.00,3.50,6,4),(12,4.00,5.00,6,6),(13,1.00,12.50,7,20),(14,5.00,5.50,8,1),(15,5.00,12.00,8,3),(16,2.00,6.00,9,17),(17,7.00,8.50,9,19),(18,1.00,12.50,9,20),(19,5.00,4.50,10,14),(20,1.00,7.00,11,7),(21,6.00,18.00,11,9),(22,6.00,12.00,12,3),(23,2.00,10.00,12,13),(24,6.00,3.50,12,4),(25,2.00,8.00,13,10),(26,2.00,3.50,14,4),(27,3.00,5.00,14,6),(28,2.00,4.00,15,5),(29,3.00,6.50,15,11),(30,1.00,15.00,15,8),(31,6.00,6.00,16,2),(32,5.00,3.50,17,4),(33,5.00,6.00,17,2),(34,2.00,8.50,18,19),(35,3.00,6.00,18,17),(36,3.00,7.00,18,7),(37,6.00,6.00,19,17),(38,7.00,5.00,20,6),(39,7.00,15.00,20,8),(40,2.00,18.00,21,9),(41,7.00,12.00,21,3),(42,7.00,18.00,21,9),(43,2.00,6.50,22,11),(44,7.00,9.00,23,18),(45,7.00,15.00,23,8),(46,6.00,6.00,24,2),(47,2.00,3.50,24,4),(48,4.00,12.00,24,3),(49,6.00,10.00,25,13),(50,5.00,8.00,26,10),(51,1.00,15.00,26,8),(52,7.00,9.00,27,18),(53,3.00,15.00,27,8),(54,5.00,5.50,27,1),(55,1.00,5.00,28,15),(56,2.00,4.00,29,5),(57,4.00,5.00,29,15),(58,4.00,3.00,30,16),(59,7.00,9.00,30,18),(60,4.00,12.00,30,3),(61,5.00,4.00,31,5),(62,7.00,6.50,32,11),(63,7.00,5.50,32,1),(64,4.00,12.50,33,20),(65,4.00,5.00,33,6),(66,7.00,3.50,33,4),(67,4.00,5.00,34,6),(68,5.00,18.00,35,9),(69,7.00,8.50,35,19),(70,7.00,15.00,36,8),(71,1.00,6.00,36,2),(72,3.00,15.00,36,8),(73,7.00,5.00,37,6),(74,2.00,7.00,38,7),(75,7.00,4.00,38,5),(76,6.00,5.00,39,15),(77,5.00,4.00,39,5),(78,5.00,6.00,39,2),(79,6.00,15.00,40,8),(80,4.00,4.00,41,5),(81,6.00,8.50,41,19),(82,6.00,4.00,42,5),(83,3.00,6.50,42,11),(84,2.00,9.00,42,18),(85,5.00,3.00,43,16),(86,1.00,8.00,44,10),(87,2.00,12.50,44,20),(88,5.00,12.00,45,3),(89,7.00,4.00,45,5),(90,3.00,6.00,45,2),(91,4.00,3.00,46,16),(92,4.00,9.00,47,18),(93,3.00,15.00,47,8),(94,4.00,10.00,48,13),(95,2.00,8.50,48,19),(96,3.00,10.00,48,13),(97,2.00,5.00,49,15),(98,4.00,3.50,50,4),(99,6.00,6.00,50,2),(100,2.00,10.00,51,13),(101,3.00,8.50,51,19),(102,1.00,6.00,51,17),(103,3.00,8.50,52,19),(104,3.00,4.50,53,14),(105,6.00,12.50,53,20),(106,3.00,5.00,54,6),(107,1.00,7.50,54,12),(108,1.00,7.00,54,7),(109,6.00,18.00,55,9),(110,2.00,9.00,56,18),(111,1.00,3.00,56,16),(112,2.00,8.00,57,10),(113,6.00,15.00,57,8),(114,7.00,4.00,57,5),(115,4.00,5.00,58,15),(116,7.00,6.00,59,17),(117,3.00,6.50,59,11),(118,7.00,3.50,60,4),(119,7.00,5.00,60,6),(120,2.00,5.00,60,15),(121,5.00,18.00,61,9),(122,6.00,6.50,62,11),(123,5.00,5.50,62,1),(124,2.00,15.00,63,8),(125,3.00,8.00,63,10),(126,5.00,3.00,63,16),(127,4.00,6.00,64,2),(128,2.00,5.50,65,1),(129,5.00,12.00,65,3),(130,2.00,3.50,66,4),(131,1.00,9.00,66,18),(132,4.00,7.50,66,12),(133,2.00,9.00,67,18),(134,6.00,12.00,68,3),(135,6.00,6.00,68,17),(136,6.00,5.00,69,15),(137,7.00,18.00,69,9),(138,1.00,9.00,69,18),(139,1.00,3.50,70,4),(140,4.00,6.00,71,17),(141,4.00,7.00,71,7),(142,6.00,10.00,72,13),(143,2.00,6.50,72,11),(144,7.00,9.00,72,18),(145,4.00,12.50,73,20),(146,6.00,6.00,74,2),(147,3.00,7.50,74,12),(148,6.00,6.50,75,11),(149,1.00,10.00,75,13),(150,2.00,9.00,75,18),(151,7.00,12.50,76,20),(152,2.00,8.00,77,10),(153,7.00,3.50,77,4),(154,1.00,6.00,78,17),(155,6.00,12.00,78,3),(156,6.00,4.00,78,5),(157,1.00,12.00,79,3),(158,2.00,3.00,80,16),(159,6.00,9.00,80,18),(160,5.00,12.00,81,3),(161,6.00,4.00,81,5),(162,6.00,6.50,81,11),(163,7.00,10.00,82,13),(164,3.00,12.50,83,20),(165,3.00,8.00,83,10),(166,1.00,3.00,84,16),(167,1.00,4.50,84,14),(168,1.00,18.00,84,9),(169,7.00,5.00,85,15),(170,3.00,15.00,86,8),(171,7.00,8.00,86,10),(172,6.00,3.00,87,16),(173,6.00,4.50,87,14),(174,4.00,12.00,87,3),(175,3.00,4.00,88,5),(176,5.00,7.00,89,7),(177,7.00,10.00,89,13),(178,4.00,4.50,90,14),(179,7.00,3.50,90,4),(180,4.00,10.00,90,13),(181,4.00,12.00,91,3),(182,5.00,6.00,92,17),(183,2.00,8.50,92,19),(184,6.00,9.00,93,18),(185,7.00,3.50,93,4),(186,3.00,4.50,93,14),(187,2.00,3.00,94,16),(188,4.00,6.50,95,11),(189,7.00,10.00,95,13),(190,2.00,5.00,96,6),(191,6.00,3.50,96,4),(192,7.00,6.00,96,2),(193,5.00,3.00,97,16),(194,6.00,4.00,98,5),(195,2.00,8.50,98,19),(196,1.00,5.50,99,1),(197,6.00,5.00,99,15),(198,5.00,12.50,99,20),(199,4.00,5.00,100,6),(200,7.00,5.00,101,6),(201,7.00,3.00,101,16),(202,1.00,9.00,102,18),(203,2.00,3.00,102,16),(204,2.00,18.00,102,9),(205,6.00,6.50,103,11),(206,3.00,18.00,104,9),(207,3.00,7.00,104,7),(208,5.00,3.00,105,16),(209,5.00,8.00,105,10),(210,7.00,5.50,105,1),(211,5.00,12.00,106,3),(212,6.00,4.00,107,5),(213,1.00,6.50,107,11),(214,3.00,4.50,108,14),(215,1.00,12.50,108,20),(216,1.00,9.00,108,18),(217,5.00,3.00,109,16),(218,2.00,5.00,110,15),(219,1.00,4.00,110,5),(220,2.00,3.00,111,16),(221,4.00,5.00,111,6),(222,1.00,7.50,111,12),(223,6.00,5.00,112,6),(224,6.00,8.50,113,19),(225,2.00,10.00,113,13),(226,4.00,6.50,114,11),(227,4.00,10.00,114,13),(228,5.00,6.00,114,2),(229,2.00,12.50,115,20),(230,6.00,8.50,116,19),(231,3.00,5.50,116,1),(232,6.00,12.00,117,3),(233,3.00,10.00,117,13),(234,4.00,7.50,117,12),(235,5.00,8.00,118,10),(236,2.00,3.50,119,4),(237,4.00,4.50,119,14),(238,3.00,5.50,120,1),(239,6.00,8.50,120,19),(240,2.00,9.00,120,18),(241,5.00,15.00,121,8),(242,3.00,9.00,122,18),(243,1.00,3.00,122,16),(244,6.00,4.00,123,5),(245,7.00,7.00,123,7),(246,2.00,5.50,123,1),(247,5.00,8.50,124,19),(248,7.00,12.50,125,20),(249,1.00,8.00,125,10),(250,7.00,18.00,126,9),(251,1.00,6.50,126,11),(252,3.00,18.00,126,9),(253,2.00,5.00,127,15),(254,4.00,9.00,128,18),(255,6.00,3.50,128,4),(256,3.00,6.00,129,2),(257,3.00,12.50,129,20),(258,1.00,7.00,129,7),(259,1.00,10.00,130,13),(260,2.00,15.00,131,8),(261,5.00,8.00,131,10),(262,1.00,12.50,132,20),(263,5.00,6.00,132,2),(264,3.00,7.00,132,7),(265,2.00,4.00,133,5),(266,7.00,12.00,134,3),(267,4.00,5.50,134,1),(268,5.00,5.00,135,6),(269,1.00,7.50,135,12),(270,4.00,7.00,135,7),(271,2.00,5.50,136,1),(272,1.00,5.00,137,15),(273,4.00,10.00,137,13),(274,5.00,15.00,138,8),(275,2.00,8.00,138,10),(276,1.00,15.00,138,8),(277,7.00,4.50,139,14),(278,7.00,10.00,140,13),(279,2.00,8.50,140,19),(280,3.00,4.50,141,14),(281,2.00,15.00,141,8),(282,2.00,9.00,141,18),(283,5.00,3.00,142,16),(284,6.00,4.00,143,5),(285,1.00,7.00,143,7),(286,1.00,6.00,144,17),(287,2.00,6.50,144,11),(288,1.00,15.00,144,8),(289,6.00,6.00,145,2),(290,1.00,6.00,146,17),(291,4.00,8.50,146,19),(292,1.00,6.00,147,17),(293,4.00,8.50,147,19),(294,3.00,5.00,147,6),(295,7.00,3.00,148,16),(296,7.00,6.00,149,2),(297,6.00,12.50,149,20),(298,7.00,8.50,150,19),(299,5.00,10.00,150,13),(300,2.00,6.50,150,11),(301,1.00,4.00,151,5),(302,4.00,12.00,152,3),(303,2.00,6.00,152,17),(304,3.00,3.50,153,4),(305,4.00,6.00,153,2),(306,7.00,12.50,153,20),(307,2.00,5.00,154,6),(308,4.00,5.50,155,1),(309,5.00,6.50,155,11),(310,4.00,7.50,156,12),(311,1.00,8.00,156,10),(312,7.00,7.50,156,12),(313,7.00,4.50,157,14),(314,6.00,7.00,158,7),(315,7.00,18.00,158,9),(316,3.00,12.00,159,3),(317,2.00,6.00,159,17),(318,5.00,4.50,159,14),(319,1.00,3.00,160,16),(320,7.00,6.00,161,17),(321,3.00,5.00,161,15),(322,5.00,4.00,162,5),(323,3.00,7.00,162,7),(324,5.00,5.00,162,6),(325,7.00,12.50,163,20),(326,7.00,4.50,164,14),(327,5.00,3.00,164,16),(328,1.00,8.50,165,19),(329,6.00,4.00,165,5),(330,2.00,6.00,165,2),(331,1.00,7.50,166,12),(332,5.00,6.00,167,2),(333,2.00,7.50,167,12),(334,1.00,10.00,168,13),(335,1.00,8.50,168,19),(336,7.00,4.00,168,5),(337,6.00,5.00,169,15),(338,2.00,7.50,170,12),(339,4.00,4.50,170,14),(340,6.00,8.50,171,19),(341,3.00,18.00,171,9),(342,5.00,6.50,171,11),(343,5.00,18.00,172,9),(344,3.00,15.00,173,8),(345,3.00,6.00,173,2),(346,2.00,12.50,174,20),(347,5.00,8.00,174,10),(348,7.00,6.00,174,17),(349,4.00,8.50,175,19),(350,6.00,3.00,176,16),(351,1.00,8.00,176,10),(352,3.00,3.50,177,4),(353,5.00,8.00,177,10),(354,3.00,8.50,177,19),(355,3.00,6.00,178,17),(356,1.00,5.00,179,15),(357,1.00,10.00,179,13),(358,5.00,9.00,180,18),(359,4.00,7.50,180,12),(360,4.00,5.50,180,1),(361,3.00,7.00,181,7),(362,2.00,4.00,182,5),(363,4.00,8.50,182,19),(364,3.00,5.00,183,6),(365,3.00,12.50,183,20),(366,1.00,8.00,183,10),(367,1.00,7.50,184,12),(368,4.00,6.50,185,11),(369,3.00,5.50,185,1),(370,4.00,6.00,186,2),(371,6.00,12.50,186,20),(372,4.00,5.00,186,6),(373,5.00,15.00,187,8),(374,3.00,5.50,188,1),(375,1.00,7.00,188,7),(376,4.00,10.00,189,13),(377,5.00,12.00,189,3),(378,2.00,7.50,189,12),(379,5.00,9.00,190,18),(380,7.00,7.00,191,7),(381,5.00,4.00,191,5),(382,7.00,6.50,192,11),(383,7.00,4.00,192,5),(384,1.00,3.50,192,4),(385,7.00,6.00,193,2),(386,6.00,7.50,194,12),(387,2.00,4.50,194,14),(388,1.00,6.00,195,17),(389,7.00,7.00,195,7),(390,7.00,3.00,195,16),(391,2.00,4.50,196,14),(392,4.00,7.50,197,12),(393,5.00,8.00,197,10),(394,7.00,12.00,198,3),(395,7.00,18.00,198,9),(396,3.00,6.50,198,11),(397,4.00,4.00,199,5),(398,4.00,6.00,200,2),(399,6.00,15.00,200,8),(400,5.00,15.00,201,8),(401,2.00,5.00,201,6),(402,2.00,3.00,201,16),(403,2.00,8.00,202,10),(404,2.00,8.50,203,19),(405,4.00,5.50,203,1),(406,1.00,12.00,204,3),(407,6.00,18.00,204,9),(408,6.00,9.00,204,18),(409,7.00,3.00,205,16),(410,7.00,12.00,206,3),(411,6.00,5.50,206,1),(412,2.00,12.00,207,3),(413,5.00,6.00,207,17),(414,3.00,7.50,207,12),(415,5.00,4.50,208,14),(416,1.00,3.00,209,16),(417,7.00,6.00,209,2),(418,3.00,4.00,210,5),(419,2.00,5.00,210,15),(420,4.00,4.50,210,14),(421,7.00,3.50,211,4),(422,5.00,4.50,212,14),(423,5.00,7.50,212,12),(424,1.00,4.00,213,5),(425,7.00,12.00,213,3),(426,7.00,18.00,213,9),(427,7.00,5.00,214,15),(428,2.00,15.00,215,8),(429,6.00,5.00,215,6),(430,4.00,4.00,216,5),(431,4.00,8.50,216,19),(432,4.00,6.00,216,17),(433,7.00,8.50,217,19),(434,7.00,4.50,218,14),(435,1.00,3.00,218,16),(436,6.00,9.00,219,18),(437,7.00,15.00,219,8),(438,1.00,12.00,219,3),(439,1.00,5.50,220,1),(440,2.00,3.50,221,4),(441,3.00,6.00,221,2),(442,1.00,15.00,222,8),(443,4.00,6.00,222,2),(444,4.00,6.50,222,11),(445,2.00,10.00,223,13),(446,3.00,12.00,224,3),(447,5.00,18.00,224,9),(448,7.00,4.50,225,14),(449,7.00,3.00,225,16),(450,1.00,7.00,225,7),(451,4.00,4.00,226,5),(452,4.00,7.00,227,7),(453,3.00,5.50,227,1),(454,3.00,12.50,228,20),(455,1.00,6.00,228,2),(456,5.00,12.50,228,20),(457,1.00,5.00,229,6),(458,2.00,6.00,230,17),(459,7.00,6.50,230,11),(460,4.00,8.00,231,10),(461,3.00,3.50,231,4),(462,4.00,4.50,231,14),(463,1.00,15.00,232,8),(464,5.00,18.00,233,9),(465,5.00,8.50,233,19),(466,4.00,18.00,234,9),(467,3.00,12.00,234,3),(468,6.00,3.50,234,4),(469,1.00,8.00,235,10),(470,1.00,18.00,236,9),(471,4.00,7.00,236,7),(472,6.00,18.00,237,9),(473,6.00,7.00,237,7),(474,2.00,4.50,237,14),(475,4.00,15.00,238,8),(476,5.00,6.00,239,2),(477,5.00,12.50,239,20),(478,3.00,5.00,240,15),(479,1.00,5.50,240,1),(480,2.00,7.50,240,12),(481,4.00,8.00,241,10),(482,3.00,3.50,242,4),(483,4.00,4.50,242,14),(484,5.00,8.50,243,19),(485,6.00,4.00,243,5),(486,6.00,12.00,243,3),(487,6.00,18.00,244,9),(488,1.00,4.50,245,14),(489,1.00,3.00,245,16),(490,7.00,12.00,246,3),(491,5.00,4.00,246,5),(492,4.00,7.00,246,7),(493,2.00,5.50,247,1),(494,4.00,12.50,248,20),(495,4.00,6.00,248,2),(496,7.00,15.00,249,8),(497,7.00,8.00,249,10),(498,2.00,4.00,249,5),(499,6.00,5.00,250,15),(500,3.00,10.00,251,13),(501,7.00,7.00,251,7),(502,2.00,6.00,252,17),(503,5.00,12.00,252,3),(504,2.00,5.00,252,6),(505,7.00,3.50,253,4),(506,1.00,8.00,254,10),(507,5.00,15.00,254,8),(508,6.00,8.50,255,19),(509,2.00,6.00,255,17),(510,1.00,6.00,255,2),(511,5.00,7.50,256,12),(512,6.00,9.00,257,18),(513,1.00,12.50,257,20),(514,6.00,4.00,258,5),(515,1.00,7.00,258,7),(516,5.00,18.00,258,9),(517,5.00,6.50,259,11),(518,1.00,15.00,260,8),(519,3.00,9.00,260,18),(520,2.00,12.00,261,3),(521,10.00,3.50,261,4),(522,1.00,5.50,262,1),(523,1.00,5.50,263,1),(524,1.00,5.50,264,1);
/*!40000 ALTER TABLE `detalle_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `direcciones`
--

DROP TABLE IF EXISTS `direcciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `direcciones` (
  `id_direccion` int NOT NULL AUTO_INCREMENT,
  `departamento` varchar(50) NOT NULL,
  `provincia` varchar(50) NOT NULL,
  `distrito` varchar(50) NOT NULL,
  `calle` varchar(100) NOT NULL,
  `referencia` varchar(150) NOT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_direccion`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `direcciones_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `direcciones`
--

LOCK TABLES `direcciones` WRITE;
/*!40000 ALTER TABLE `direcciones` DISABLE KEYS */;
INSERT INTO `direcciones` VALUES (9,'Lima','Lima','Lima','Calle Los Alamos 567','Cerca al estadio',1),(30,'Lima','Lima','Santiago de Surco','Jr. Alonso de Molina 605','Frente al parque',23),(31,'Lima','Lima','Miraflores','Calle Alcanfores 450','A una cuadra del mercado',24),(32,'Lima','Lima','Barranco','Jirón Centenario 130','Cerca de la avenida principal',25),(33,'Lima','Lima','Lima','Av. Aija 564','',26);
/*!40000 ALTER TABLE `direcciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_verification_token`
--

DROP TABLE IF EXISTS `email_verification_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_verification_token` (
  `id_token` int NOT NULL AUTO_INCREMENT,
  `id_usuario` int NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_token`),
  KEY `idx_token` (`token`),
  KEY `idx_usuario` (`id_usuario`),
  CONSTRAINT `fk_evt_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_verification_token`
--

LOCK TABLES `email_verification_token` WRITE;
/*!40000 ALTER TABLE `email_verification_token` DISABLE KEYS */;
INSERT INTO `email_verification_token` VALUES (10,26,'WLDZ_YULEH3u22tOXAAd','2026-10-23 18:50:17',1,'2026-10-22 18:50:17');
/*!40000 ALTER TABLE `email_verification_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_venta`
--

DROP TABLE IF EXISTS `estado_venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `estado_venta` (
  `id_estado_venta` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) NOT NULL,
  PRIMARY KEY (`id_estado_venta`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_venta`
--

LOCK TABLES `estado_venta` WRITE;
/*!40000 ALTER TABLE `estado_venta` DISABLE KEYS */;
INSERT INTO `estado_venta` VALUES (8,'ANULADA'),(7,'COMPLETADA'),(6,'PAGADA'),(5,'PENDIENTE');
/*!40000 ALTER TABLE `estado_venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `f_vencimiento`
--

DROP TABLE IF EXISTS `f_vencimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `f_vencimiento` (
  `id_fecha_vencimiento` int NOT NULL AUTO_INCREMENT,
  `fecha_vencimiento` date DEFAULT NULL,
  PRIMARY KEY (`id_fecha_vencimiento`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `f_vencimiento`
--

LOCK TABLES `f_vencimiento` WRITE;
/*!40000 ALTER TABLE `f_vencimiento` DISABLE KEYS */;
INSERT INTO `f_vencimiento` VALUES (1,'2026-07-29'),(2,'2026-06-15'),(3,'2026-06-10'),(4,'2026-06-20'),(5,'2026-06-25'),(6,'2026-07-05'),(7,'2026-06-30'),(8,'2026-07-15'),(9,'2026-07-10'),(10,'2026-07-20'),(11,'2026-07-08'),(12,'2026-07-25'),(13,'2026-06-28'),(14,'2026-07-12'),(15,'2026-07-18'),(16,'2026-06-22'),(17,'2026-07-28'),(18,'2026-06-18');
/*!40000 ALTER TABLE `f_vencimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mfa_codigo`
--

DROP TABLE IF EXISTS `mfa_codigo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mfa_codigo` (
  `id_mfa` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(255) NOT NULL,
  `expira` datetime(6) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `id_usuario` int NOT NULL,
  `intentos` int NOT NULL,
  `usado` bit(1) NOT NULL,
  PRIMARY KEY (`id_mfa`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mfa_codigo`
--

LOCK TABLES `mfa_codigo` WRITE;
/*!40000 ALTER TABLE `mfa_codigo` DISABLE KEYS */;
INSERT INTO `mfa_codigo` VALUES (1,'898210','2026-10-22 17:58:06.679880','2026-10-22 17:53:06.679880',1,3,_binary ''),(2,'230137','2026-10-22 17:59:52.166923','2026-10-22 17:54:52.166923',1,3,_binary ''),(3,'305602','2026-10-22 18:00:03.919677','2026-10-22 17:55:03.919677',1,3,_binary ''),(4,'401338','2026-10-22 18:00:11.519984','2026-10-22 17:55:11.519984',1,3,_binary ''),(5,'624289','2026-10-22 18:00:17.912062','2026-10-22 17:55:17.912062',1,3,_binary ''),(6,'212845','2026-10-22 18:00:23.188944','2026-10-22 17:55:23.188944',1,3,_binary ''),(7,'204031','2026-10-22 18:00:30.331865','2026-10-22 17:55:30.331865',1,3,_binary ''),(8,'536007','2026-10-22 18:01:56.926924','2026-10-22 17:56:56.926924',1,0,_binary ''),(9,'694192','2026-10-22 18:24:25.974371','2026-10-22 18:19:25.974371',1,3,_binary ''),(10,'792701','2026-10-22 18:27:23.155139','2026-10-22 18:22:23.155139',1,0,_binary ''),(11,'866118','2026-10-22 18:55:41.584603','2026-10-22 18:50:41.584603',26,0,_binary ''),(12,'209379','2026-10-22 19:00:45.781199','2026-10-22 18:55:45.781199',1,0,_binary ''),(13,'219409','2026-10-23 14:28:37.136784','2026-10-23 14:23:37.136784',1,0,_binary ''),(14,'300604','2026-10-23 22:15:32.851229','2026-10-23 22:10:32.851229',1,0,_binary ''),(15,'957173','2026-10-24 21:45:30.931124','2026-10-24 21:40:30.931124',1,0,_binary ''),(16,'905733','2026-10-24 21:56:40.961327','2026-10-24 21:51:40.961327',1,0,_binary ''),(17,'885292','2026-10-24 22:11:57.322401','2026-10-24 22:06:57.322401',1,0,_binary ''),(18,'622107','2026-10-24 22:32:23.511924','2026-10-24 22:27:23.511924',1,0,_binary '');
/*!40000 ALTER TABLE `mfa_codigo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `modulo`
--

DROP TABLE IF EXISTS `modulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modulo` (
  `id_modulo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `ruta` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_modulo`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `modulo`
--

LOCK TABLES `modulo` WRITE;
/*!40000 ALTER TABLE `modulo` DISABLE KEYS */;
/*!40000 ALTER TABLE `modulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimientos`
--

DROP TABLE IF EXISTS `movimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimientos` (
  `id_movimiento` int NOT NULL AUTO_INCREMENT,
  `id_venta` int NOT NULL,
  `id_estado_anterior` int DEFAULT NULL,
  `id_estado_nuevo` int NOT NULL,
  `fecha_movimiento` datetime DEFAULT CURRENT_TIMESTAMP,
  `id_usuario` int NOT NULL,
  `observacion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_movimiento`),
  KEY `id_venta` (`id_venta`),
  KEY `id_estado_anterior` (`id_estado_anterior`),
  KEY `id_estado_nuevo` (`id_estado_nuevo`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `movimientos_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `venta` (`id_venta`),
  CONSTRAINT `movimientos_ibfk_2` FOREIGN KEY (`id_estado_anterior`) REFERENCES `estado_venta` (`id_estado_venta`),
  CONSTRAINT `movimientos_ibfk_3` FOREIGN KEY (`id_estado_nuevo`) REFERENCES `estado_venta` (`id_estado_venta`),
  CONSTRAINT `movimientos_ibfk_4` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=261 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimientos`
--

LOCK TABLES `movimientos` WRITE;
/*!40000 ALTER TABLE `movimientos` DISABLE KEYS */;
INSERT INTO `movimientos` VALUES (1,1,NULL,6,'2026-10-18 10:02:44',25,'Comprobante entregado al cliente'),(2,2,NULL,6,'2026-09-02 14:55:44',23,'Pago confirmado y comprobante emitido'),(3,3,NULL,6,'2026-10-06 10:34:48',23,'Venta finalizada sin observaciones'),(4,4,NULL,6,'2026-09-17 10:06:29',24,'Venta registrada correctamente'),(5,5,NULL,6,'2026-09-11 17:53:27',23,'Operación completada en caja'),(6,6,NULL,6,'2026-09-05 12:17:41',23,'Pago recibido satisfactoriamente'),(7,7,NULL,6,'2026-10-13 11:21:11',24,'Pago recibido satisfactoriamente'),(8,8,NULL,6,'2026-10-02 10:42:06',23,'Venta finalizada sin observaciones'),(9,9,NULL,6,'2026-09-14 08:25:10',24,'Pago confirmado y comprobante emitido'),(10,10,NULL,6,'2026-10-07 10:14:22',25,'Comprobante entregado al cliente'),(11,11,NULL,6,'2026-09-27 11:19:44',23,'Comprobante entregado al cliente'),(12,12,NULL,6,'2026-09-05 19:22:02',24,'Comprobante entregado al cliente'),(13,13,NULL,6,'2026-10-17 18:53:02',24,'Pago confirmado y comprobante emitido'),(14,14,NULL,6,'2026-10-12 15:53:05',24,'Venta registrada correctamente'),(15,15,NULL,6,'2026-10-14 18:55:37',25,'Venta registrada correctamente'),(16,16,NULL,6,'2026-09-30 19:12:35',24,'Venta registrada correctamente'),(17,17,NULL,6,'2026-09-04 17:04:21',23,'Operación completada en caja'),(18,18,NULL,6,'2026-09-11 10:19:06',24,'Pago confirmado y comprobante emitido'),(19,19,NULL,6,'2026-10-19 15:18:58',25,'Pago confirmado y comprobante emitido'),(20,20,NULL,6,'2026-09-20 08:16:15',24,'Venta registrada correctamente'),(21,21,NULL,6,'2026-10-20 18:17:15',24,'Operación completada en caja'),(22,22,NULL,6,'2026-09-28 11:30:03',25,'Venta registrada correctamente'),(23,23,NULL,6,'2026-09-18 08:15:11',23,'Venta registrada correctamente'),(24,24,NULL,6,'2026-09-19 10:20:28',25,'Comprobante entregado al cliente'),(25,25,NULL,6,'2026-10-11 18:35:00',25,'Venta finalizada sin observaciones'),(26,26,NULL,6,'2026-10-13 17:59:10',25,'Venta finalizada sin observaciones'),(27,27,NULL,6,'2026-09-21 18:20:12',23,'Venta finalizada sin observaciones'),(28,28,NULL,6,'2026-10-16 08:16:51',23,'Operación completada en caja'),(29,29,NULL,6,'2026-09-08 16:35:41',23,'Operación completada en caja'),(30,30,NULL,6,'2026-09-19 14:58:24',23,'Venta finalizada sin observaciones'),(31,31,NULL,6,'2026-10-15 17:11:28',23,'Venta finalizada sin observaciones'),(32,32,NULL,6,'2026-10-13 10:14:42',23,'Pago confirmado y comprobante emitido'),(33,33,NULL,6,'2026-10-15 15:49:24',23,'Comprobante entregado al cliente'),(34,34,NULL,6,'2026-09-12 19:23:23',24,'Venta registrada correctamente'),(35,35,NULL,6,'2026-10-08 19:03:29',23,'Operación completada en caja'),(36,36,NULL,6,'2026-09-08 15:07:07',23,'Operación completada en caja'),(37,37,NULL,6,'2026-09-06 11:30:13',24,'Venta registrada correctamente'),(38,38,NULL,6,'2026-10-11 08:17:02',25,'Venta finalizada sin observaciones'),(39,39,NULL,6,'2026-10-05 11:48:14',25,'Comprobante entregado al cliente'),(40,40,NULL,6,'2026-09-14 14:40:01',23,'Pago recibido satisfactoriamente'),(41,41,NULL,6,'2026-09-08 10:59:35',24,'Operación completada en caja'),(42,42,NULL,6,'2026-10-08 09:41:17',23,'Venta registrada correctamente'),(43,43,NULL,6,'2026-10-10 08:05:05',23,'Operación completada en caja'),(44,44,NULL,6,'2026-10-19 10:28:24',23,'Pago confirmado y comprobante emitido'),(45,45,NULL,6,'2026-09-27 18:24:36',25,'Comprobante entregado al cliente'),(46,46,NULL,6,'2026-10-07 19:20:12',23,'Pago confirmado y comprobante emitido'),(47,47,NULL,6,'2026-10-05 19:59:18',24,'Venta finalizada sin observaciones'),(48,48,NULL,6,'2026-09-04 17:24:15',24,'Pago recibido satisfactoriamente'),(49,49,NULL,6,'2026-10-12 11:29:59',24,'Operación completada en caja'),(50,50,NULL,6,'2026-10-03 18:15:26',23,'Comprobante entregado al cliente'),(51,51,NULL,6,'2026-09-27 19:49:00',24,'Venta finalizada sin observaciones'),(52,52,NULL,6,'2026-09-09 11:02:10',23,'Pago confirmado y comprobante emitido'),(53,53,NULL,6,'2026-10-17 10:03:28',23,'Comprobante entregado al cliente'),(54,54,NULL,6,'2026-09-18 12:27:07',23,'Operación completada en caja'),(55,55,NULL,6,'2026-09-04 12:49:49',23,'Pago recibido satisfactoriamente'),(56,56,NULL,6,'2026-09-02 10:59:21',23,'Venta registrada correctamente'),(57,57,NULL,6,'2026-10-14 11:29:27',23,'Venta registrada correctamente'),(58,58,NULL,6,'2026-10-05 12:26:10',23,'Venta finalizada sin observaciones'),(59,59,NULL,6,'2026-09-09 18:49:28',25,'Comprobante entregado al cliente'),(60,60,NULL,6,'2026-10-22 12:56:19',23,'Operación completada en caja'),(61,61,NULL,6,'2026-09-02 12:12:23',25,'Operación completada en caja'),(62,62,NULL,6,'2026-09-28 10:16:19',25,'Pago recibido satisfactoriamente'),(63,63,NULL,6,'2026-10-16 17:46:23',24,'Venta registrada correctamente'),(64,64,NULL,6,'2026-09-03 10:28:18',24,'Comprobante entregado al cliente'),(65,65,NULL,6,'2026-10-07 12:53:24',25,'Pago confirmado y comprobante emitido'),(66,66,NULL,6,'2026-09-27 14:25:00',25,'Venta finalizada sin observaciones'),(67,67,NULL,6,'2026-10-15 08:34:28',24,'Comprobante entregado al cliente'),(68,68,NULL,6,'2026-10-16 11:00:23',24,'Pago recibido satisfactoriamente'),(69,69,NULL,6,'2026-09-16 09:28:01',23,'Pago recibido satisfactoriamente'),(70,70,NULL,6,'2026-10-09 19:05:14',23,'Comprobante entregado al cliente'),(71,71,NULL,6,'2026-10-07 10:34:52',23,'Pago confirmado y comprobante emitido'),(72,72,NULL,6,'2026-09-03 09:34:12',23,'Comprobante entregado al cliente'),(73,73,NULL,6,'2026-10-03 13:52:50',25,'Pago confirmado y comprobante emitido'),(74,74,NULL,6,'2026-10-14 14:59:01',25,'Venta registrada correctamente'),(75,75,NULL,6,'2026-09-30 08:51:11',25,'Pago recibido satisfactoriamente'),(76,76,NULL,6,'2026-10-18 16:02:09',24,'Operación completada en caja'),(77,77,NULL,6,'2026-10-04 18:16:11',23,'Pago recibido satisfactoriamente'),(78,78,NULL,6,'2026-10-07 18:32:22',24,'Pago confirmado y comprobante emitido'),(79,79,NULL,6,'2026-10-09 12:12:22',25,'Venta finalizada sin observaciones'),(80,80,NULL,6,'2026-10-04 19:49:27',23,'Operación completada en caja'),(81,81,NULL,6,'2026-09-16 08:20:13',24,'Pago recibido satisfactoriamente'),(82,82,NULL,6,'2026-09-06 14:27:55',24,'Pago recibido satisfactoriamente'),(83,83,NULL,6,'2026-09-08 15:38:35',24,'Pago recibido satisfactoriamente'),(84,84,NULL,6,'2026-09-09 18:52:00',25,'Venta finalizada sin observaciones'),(85,85,NULL,6,'2026-09-07 15:08:22',25,'Comprobante entregado al cliente'),(86,86,NULL,6,'2026-10-03 08:13:20',23,'Comprobante entregado al cliente'),(87,87,NULL,6,'2026-09-23 13:33:12',23,'Comprobante entregado al cliente'),(88,88,NULL,6,'2026-09-12 16:50:21',24,'Venta registrada correctamente'),(89,89,NULL,6,'2026-09-14 19:14:59',23,'Pago recibido satisfactoriamente'),(90,90,NULL,6,'2026-09-05 14:21:38',23,'Venta finalizada sin observaciones'),(91,91,NULL,6,'2026-10-21 13:08:20',24,'Comprobante entregado al cliente'),(92,92,NULL,6,'2026-10-19 11:55:10',23,'Pago confirmado y comprobante emitido'),(93,93,NULL,6,'2026-10-17 18:45:16',24,'Venta finalizada sin observaciones'),(94,94,NULL,6,'2026-10-16 16:49:25',25,'Operación completada en caja'),(95,95,NULL,6,'2026-10-10 12:31:21',23,'Operación completada en caja'),(96,96,NULL,6,'2026-09-30 13:01:47',25,'Operación completada en caja'),(97,97,NULL,6,'2026-10-22 13:12:13',25,'Venta registrada correctamente'),(98,98,NULL,6,'2026-09-03 13:56:56',23,'Pago confirmado y comprobante emitido'),(99,99,NULL,6,'2026-10-03 11:36:12',23,'Pago confirmado y comprobante emitido'),(100,100,NULL,6,'2026-09-15 14:56:00',25,'Venta finalizada sin observaciones'),(101,101,NULL,6,'2026-09-09 13:50:08',24,'Comprobante entregado al cliente'),(102,102,NULL,6,'2026-10-09 15:02:08',24,'Venta finalizada sin observaciones'),(103,103,NULL,6,'2026-09-21 18:57:02',23,'Pago confirmado y comprobante emitido'),(104,104,NULL,6,'2026-09-12 17:46:59',24,'Pago recibido satisfactoriamente'),(105,105,NULL,6,'2026-09-10 10:51:01',24,'Venta registrada correctamente'),(106,106,NULL,6,'2026-10-06 14:18:17',25,'Venta registrada correctamente'),(107,107,NULL,6,'2026-09-18 09:43:29',23,'Venta registrada correctamente'),(108,108,NULL,6,'2026-09-17 18:40:52',23,'Venta finalizada sin observaciones'),(109,109,NULL,6,'2026-10-01 17:55:08',25,'Pago confirmado y comprobante emitido'),(110,110,NULL,6,'2026-10-14 12:35:19',23,'Venta registrada correctamente'),(111,111,NULL,6,'2026-10-16 09:42:43',24,'Venta registrada correctamente'),(112,112,NULL,6,'2026-09-04 09:20:37',23,'Venta registrada correctamente'),(113,113,NULL,6,'2026-09-14 18:52:01',25,'Pago recibido satisfactoriamente'),(114,114,NULL,6,'2026-10-01 10:48:06',23,'Pago confirmado y comprobante emitido'),(115,115,NULL,6,'2026-10-15 15:22:16',25,'Pago confirmado y comprobante emitido'),(116,116,NULL,6,'2026-10-21 12:03:02',24,'Pago confirmado y comprobante emitido'),(117,117,NULL,6,'2026-09-17 14:19:06',25,'Venta finalizada sin observaciones'),(118,118,NULL,6,'2026-10-20 12:38:15',25,'Pago recibido satisfactoriamente'),(119,119,NULL,6,'2026-09-08 19:09:05',23,'Operación completada en caja'),(120,120,NULL,6,'2026-10-11 17:36:06',23,'Pago confirmado y comprobante emitido'),(121,121,NULL,6,'2026-10-21 10:59:42',25,'Comprobante entregado al cliente'),(122,122,NULL,6,'2026-09-01 11:34:14',24,'Comprobante entregado al cliente'),(123,123,NULL,6,'2026-09-07 08:58:20',25,'Comprobante entregado al cliente'),(124,124,NULL,6,'2026-10-04 17:29:57',24,'Operación completada en caja'),(125,125,NULL,6,'2026-09-08 13:30:35',24,'Venta registrada correctamente'),(126,126,NULL,6,'2026-09-22 17:34:09',24,'Venta registrada correctamente'),(127,127,NULL,6,'2026-09-16 10:03:55',25,'Venta registrada correctamente'),(128,128,NULL,6,'2026-10-17 12:07:08',23,'Venta finalizada sin observaciones'),(129,129,NULL,6,'2026-09-01 08:11:28',23,'Pago confirmado y comprobante emitido'),(130,130,NULL,6,'2026-10-16 13:41:33',23,'Venta registrada correctamente'),(131,131,NULL,6,'2026-10-14 16:19:35',23,'Venta registrada correctamente'),(132,132,NULL,6,'2026-09-14 11:43:35',23,'Operación completada en caja'),(133,133,NULL,6,'2026-10-10 10:57:23',25,'Venta registrada correctamente'),(134,134,NULL,6,'2026-09-29 08:58:42',23,'Comprobante entregado al cliente'),(135,135,NULL,6,'2026-10-21 15:28:08',25,'Pago confirmado y comprobante emitido'),(136,136,NULL,6,'2026-10-03 09:10:16',23,'Venta finalizada sin observaciones'),(137,137,NULL,6,'2026-09-03 16:43:36',23,'Venta finalizada sin observaciones'),(138,138,NULL,6,'2026-10-18 10:38:35',25,'Venta registrada correctamente'),(139,139,NULL,6,'2026-09-26 08:57:25',25,'Operación completada en caja'),(140,140,NULL,6,'2026-10-17 17:33:44',24,'Venta finalizada sin observaciones'),(141,141,NULL,6,'2026-09-17 19:22:26',24,'Venta finalizada sin observaciones'),(142,142,NULL,6,'2026-09-27 13:24:06',23,'Venta finalizada sin observaciones'),(143,143,NULL,6,'2026-10-03 14:24:26',23,'Venta finalizada sin observaciones'),(144,144,NULL,6,'2026-10-14 10:19:23',25,'Operación completada en caja'),(145,145,NULL,6,'2026-09-06 15:11:01',24,'Pago recibido satisfactoriamente'),(146,146,NULL,6,'2026-10-06 08:45:11',23,'Operación completada en caja'),(147,147,NULL,6,'2026-09-02 16:23:17',23,'Operación completada en caja'),(148,148,NULL,6,'2026-09-17 09:50:20',25,'Venta finalizada sin observaciones'),(149,149,NULL,6,'2026-10-13 12:54:56',24,'Venta finalizada sin observaciones'),(150,150,NULL,6,'2026-09-12 14:39:21',24,'Operación completada en caja'),(151,151,NULL,6,'2026-10-12 14:42:49',23,'Pago recibido satisfactoriamente'),(152,152,NULL,6,'2026-09-04 08:16:17',23,'Pago recibido satisfactoriamente'),(153,153,NULL,6,'2026-10-08 14:53:07',23,'Venta registrada correctamente'),(154,154,NULL,6,'2026-09-07 10:51:16',23,'Venta finalizada sin observaciones'),(155,155,NULL,6,'2026-10-07 15:12:02',23,'Venta finalizada sin observaciones'),(156,156,NULL,6,'2026-09-03 11:00:10',24,'Comprobante entregado al cliente'),(157,157,NULL,6,'2026-09-05 13:29:38',23,'Pago confirmado y comprobante emitido'),(158,158,NULL,6,'2026-10-16 11:18:29',24,'Pago recibido satisfactoriamente'),(159,159,NULL,6,'2026-09-16 09:37:09',23,'Venta registrada correctamente'),(160,160,NULL,6,'2026-10-03 19:54:12',23,'Comprobante entregado al cliente'),(161,161,NULL,6,'2026-10-21 19:23:00',23,'Venta finalizada sin observaciones'),(162,162,NULL,6,'2026-10-19 14:02:28',23,'Venta finalizada sin observaciones'),(163,163,NULL,6,'2026-10-17 17:22:22',23,'Venta finalizada sin observaciones'),(164,164,NULL,6,'2026-09-26 15:10:07',24,'Operación completada en caja'),(165,165,NULL,6,'2026-10-10 10:11:27',25,'Venta registrada correctamente'),(166,166,NULL,6,'2026-10-12 15:07:39',25,'Operación completada en caja'),(167,167,NULL,6,'2026-10-18 08:36:43',25,'Operación completada en caja'),(168,168,NULL,6,'2026-09-07 14:59:28',23,'Pago confirmado y comprobante emitido'),(169,169,NULL,6,'2026-09-05 18:03:16',23,'Venta finalizada sin observaciones'),(170,170,NULL,6,'2026-09-26 15:27:27',24,'Pago recibido satisfactoriamente'),(171,171,NULL,6,'2026-10-02 12:09:41',24,'Pago recibido satisfactoriamente'),(172,172,NULL,6,'2026-09-22 14:44:01',23,'Operación completada en caja'),(173,173,NULL,6,'2026-10-10 19:55:07',23,'Venta registrada correctamente'),(174,174,NULL,6,'2026-09-17 14:09:38',23,'Comprobante entregado al cliente'),(175,175,NULL,6,'2026-09-27 19:38:16',23,'Pago confirmado y comprobante emitido'),(176,176,NULL,6,'2026-09-05 11:12:30',23,'Pago confirmado y comprobante emitido'),(177,177,NULL,6,'2026-10-09 19:46:38',25,'Pago confirmado y comprobante emitido'),(178,178,NULL,6,'2026-09-04 09:00:41',25,'Operación completada en caja'),(179,179,NULL,6,'2026-09-26 14:17:29',25,'Venta registrada correctamente'),(180,180,NULL,6,'2026-09-07 16:07:10',24,'Comprobante entregado al cliente'),(181,181,NULL,6,'2026-10-19 10:20:28',25,'Comprobante entregado al cliente'),(182,182,NULL,6,'2026-09-27 08:01:26',23,'Pago confirmado y comprobante emitido'),(183,183,NULL,6,'2026-09-01 09:37:14',25,'Comprobante entregado al cliente'),(184,184,NULL,6,'2026-09-20 10:11:17',24,'Venta registrada correctamente'),(185,185,NULL,6,'2026-09-26 17:36:55',24,'Operación completada en caja'),(186,186,NULL,6,'2026-09-28 19:07:13',25,'Venta registrada correctamente'),(187,187,NULL,6,'2026-09-14 19:13:15',25,'Pago recibido satisfactoriamente'),(188,188,NULL,6,'2026-10-15 15:35:38',24,'Pago confirmado y comprobante emitido'),(189,189,NULL,6,'2026-09-15 17:09:00',25,'Comprobante entregado al cliente'),(190,190,NULL,6,'2026-09-28 17:05:59',23,'Venta registrada correctamente'),(191,191,NULL,6,'2026-10-08 16:32:29',23,'Venta registrada correctamente'),(192,192,NULL,6,'2026-09-24 11:54:55',25,'Venta registrada correctamente'),(193,193,NULL,6,'2026-10-08 14:07:39',25,'Operación completada en caja'),(194,194,NULL,6,'2026-10-21 09:36:48',24,'Pago confirmado y comprobante emitido'),(195,195,NULL,6,'2026-09-09 09:28:38',24,'Comprobante entregado al cliente'),(196,196,NULL,6,'2026-09-27 13:24:26',23,'Venta finalizada sin observaciones'),(197,197,NULL,6,'2026-10-07 13:21:24',25,'Comprobante entregado al cliente'),(198,198,NULL,6,'2026-10-04 18:14:31',25,'Pago recibido satisfactoriamente'),(199,199,NULL,6,'2026-10-10 08:02:01',25,'Pago recibido satisfactoriamente'),(200,200,NULL,6,'2026-09-16 15:04:19',24,'Operación completada en caja'),(201,201,NULL,6,'2026-09-02 09:52:05',24,'Pago recibido satisfactoriamente'),(202,202,NULL,6,'2026-09-08 19:02:15',24,'Operación completada en caja'),(203,203,NULL,6,'2026-09-14 10:37:39',24,'Venta registrada correctamente'),(204,204,NULL,6,'2026-10-13 16:04:12',23,'Comprobante entregado al cliente'),(205,205,NULL,6,'2026-10-03 14:33:26',25,'Comprobante entregado al cliente'),(206,206,NULL,6,'2026-09-27 13:22:58',24,'Venta finalizada sin observaciones'),(207,207,NULL,6,'2026-09-09 13:09:28',25,'Venta finalizada sin observaciones'),(208,208,NULL,6,'2026-09-10 13:55:11',23,'Venta registrada correctamente'),(209,209,NULL,6,'2026-10-10 12:36:15',23,'Venta registrada correctamente'),(210,210,NULL,6,'2026-09-07 15:32:54',23,'Pago confirmado y comprobante emitido'),(211,211,NULL,6,'2026-09-17 19:17:36',24,'Comprobante entregado al cliente'),(212,212,NULL,6,'2026-09-07 11:32:14',24,'Pago confirmado y comprobante emitido'),(213,213,NULL,6,'2026-09-17 16:42:20',24,'Venta finalizada sin observaciones'),(214,214,NULL,6,'2026-09-28 11:50:39',24,'Venta registrada correctamente'),(215,215,NULL,6,'2026-10-20 08:30:11',24,'Operación completada en caja'),(216,216,NULL,6,'2026-09-28 09:15:17',23,'Venta registrada correctamente'),(217,217,NULL,6,'2026-09-22 11:48:21',23,'Operación completada en caja'),(218,218,NULL,6,'2026-10-03 12:42:12',25,'Venta finalizada sin observaciones'),(219,219,NULL,6,'2026-09-19 13:18:46',23,'Pago confirmado y comprobante emitido'),(220,220,NULL,6,'2026-10-12 16:47:25',23,'Venta registrada correctamente'),(221,221,NULL,6,'2026-09-24 09:54:01',23,'Pago recibido satisfactoriamente'),(222,222,NULL,6,'2026-09-02 18:25:13',25,'Venta registrada correctamente'),(223,223,NULL,6,'2026-10-22 11:44:27',23,'Pago recibido satisfactoriamente'),(224,224,NULL,6,'2026-09-25 11:14:48',23,'Pago confirmado y comprobante emitido'),(225,225,NULL,6,'2026-10-21 11:38:14',24,'Venta finalizada sin observaciones'),(226,226,NULL,6,'2026-10-03 11:04:04',23,'Pago confirmado y comprobante emitido'),(227,227,NULL,6,'2026-09-19 08:57:32',23,'Venta finalizada sin observaciones'),(228,228,NULL,6,'2026-09-24 08:51:41',25,'Venta registrada correctamente'),(229,229,NULL,6,'2026-09-06 15:17:13',24,'Operación completada en caja'),(230,230,NULL,6,'2026-09-29 11:05:52',24,'Comprobante entregado al cliente'),(231,231,NULL,6,'2026-09-27 09:21:06',25,'Comprobante entregado al cliente'),(232,232,NULL,6,'2026-09-29 09:22:50',23,'Comprobante entregado al cliente'),(233,233,NULL,6,'2026-09-11 15:13:56',24,'Comprobante entregado al cliente'),(234,234,NULL,6,'2026-09-06 12:52:07',24,'Operación completada en caja'),(235,235,NULL,6,'2026-09-04 19:38:33',25,'Pago recibido satisfactoriamente'),(236,236,NULL,6,'2026-09-10 17:25:01',23,'Venta registrada correctamente'),(237,237,NULL,6,'2026-10-10 17:05:13',25,'Operación completada en caja'),(238,238,NULL,6,'2026-10-01 15:35:16',24,'Comprobante entregado al cliente'),(239,239,NULL,6,'2026-09-17 12:09:14',23,'Pago confirmado y comprobante emitido'),(240,240,NULL,6,'2026-09-16 10:49:39',23,'Operación completada en caja'),(241,241,NULL,6,'2026-10-04 16:32:15',25,'Operación completada en caja'),(242,242,NULL,6,'2026-09-20 18:29:05',23,'Pago recibido satisfactoriamente'),(243,243,NULL,6,'2026-10-16 11:12:09',24,'Pago recibido satisfactoriamente'),(244,244,NULL,6,'2026-09-03 15:29:00',24,'Pago confirmado y comprobante emitido'),(245,245,NULL,6,'2026-09-05 17:47:04',24,'Venta finalizada sin observaciones'),(246,246,NULL,6,'2026-09-03 18:44:30',25,'Venta finalizada sin observaciones'),(247,247,NULL,6,'2026-09-25 14:42:10',25,'Pago confirmado y comprobante emitido'),(248,248,NULL,6,'2026-10-20 12:10:03',23,'Venta registrada correctamente'),(249,249,NULL,6,'2026-10-14 10:37:43',25,'Venta registrada correctamente'),(250,250,NULL,6,'2026-10-17 10:44:32',23,'Comprobante entregado al cliente'),(251,251,NULL,6,'2026-10-07 13:23:04',23,'Comprobante entregado al cliente'),(252,252,NULL,6,'2026-10-01 11:32:46',25,'Pago confirmado y comprobante emitido'),(253,253,NULL,6,'2026-09-09 17:49:02',23,'Pago confirmado y comprobante emitido'),(254,254,NULL,6,'2026-10-06 18:46:13',23,'Pago recibido satisfactoriamente'),(255,255,NULL,6,'2026-09-18 19:14:35',24,'Pago recibido satisfactoriamente'),(256,256,NULL,6,'2026-09-08 19:07:03',23,'Venta registrada correctamente'),(257,257,NULL,6,'2026-10-12 17:51:17',23,'Pago recibido satisfactoriamente'),(258,258,NULL,6,'2026-09-17 18:27:50',23,'Venta finalizada sin observaciones'),(259,259,NULL,6,'2026-09-19 18:51:00',23,'Pago confirmado y comprobante emitido'),(260,260,NULL,6,'2026-10-22 17:19:23',24,'Pago recibido satisfactoriamente');
/*!40000 ALTER TABLE `movimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nota_credito`
--

DROP TABLE IF EXISTS `nota_credito`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `nota_credito` (
  `id_nota_credito` int NOT NULL AUTO_INCREMENT,
  `serie` varchar(4) NOT NULL DEFAULT 'NC01',
  `numero` int NOT NULL,
  `fecha_emision` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `tipo` enum('TOTAL','PARCIAL') NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `motivo` varchar(200) NOT NULL,
  `id_venta_original` int NOT NULL,
  `id_usuario` int NOT NULL,
  `id_cliente` int DEFAULT NULL,
  PRIMARY KEY (`id_nota_credito`),
  UNIQUE KEY `uk_nota_credito_serie_numero` (`serie`,`numero`),
  KEY `idx_nc_venta_original` (`id_venta_original`),
  KEY `idx_nc_usuario` (`id_usuario`),
  KEY `idx_nc_cliente` (`id_cliente`),
  CONSTRAINT `fk_nc_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `fk_nc_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_nc_venta_original` FOREIGN KEY (`id_venta_original`) REFERENCES `venta` (`id_venta`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nota_credito`
--

LOCK TABLES `nota_credito` WRITE;
/*!40000 ALTER TABLE `nota_credito` DISABLE KEYS */;
/*!40000 ALTER TABLE `nota_credito` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `origen_producto`
--

DROP TABLE IF EXISTS `origen_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `origen_producto` (
  `id_origen` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_origen`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `origen_producto`
--

LOCK TABLES `origen_producto` WRITE;
/*!40000 ALTER TABLE `origen_producto` DISABLE KEYS */;
INSERT INTO `origen_producto` VALUES (1,'Nacional'),(2,'Importado');
/*!40000 ALTER TABLE `origen_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pago_niubiz`
--

DROP TABLE IF EXISTS `pago_niubiz`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pago_niubiz` (
  `id_pago_niubiz` int NOT NULL AUTO_INCREMENT,
  `action_code` varchar(255) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `estado` varchar(255) NOT NULL,
  `fecha_creacion` datetime(6) DEFAULT NULL,
  `fecha_respuesta` datetime(6) DEFAULT NULL,
  `id_venta` int DEFAULT NULL,
  `marca` varchar(255) DEFAULT NULL,
  `monto` decimal(38,2) NOT NULL,
  `purchase_number` bigint NOT NULL,
  `tarjeta` varchar(255) DEFAULT NULL,
  `transaction_token` varchar(255) DEFAULT NULL,
  `venta_json` text,
  PRIMARY KEY (`id_pago_niubiz`),
  UNIQUE KEY `UKo7pbxyqp2lw00n9i5qxux24hg` (`purchase_number`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pago_niubiz`
--

LOCK TABLES `pago_niubiz` WRITE;
/*!40000 ALTER TABLE `pago_niubiz` DISABLE KEYS */;
INSERT INTO `pago_niubiz` VALUES (1,'000','Aprobado y completado con exito','APROBADO','2026-10-22 18:52:27.031121','2026-10-22 18:53:19.274889',261,'visa',69.62,792713147019,'447411******2240','480597DA45DB46858597DA45DB568525','{\"tipoComprobante\":\"BOLETA\",\"metodoPago\":\"TARJETA\",\"clienteRUC\":null,\"clienteDNI\":\"10001088\",\"clienteNombre\":\"KEIKO SOFIA FUJIMORI HIGUCHI\",\"clienteRazonSocial\":null,\"subtotal\":59,\"igv\":10.62,\"total\":69.62,\"detalles\":[{\"idProducto\":3,\"cantidad\":2,\"precioUnitario\":12},{\"idProducto\":4,\"cantidad\":10,\"precioUnitario\":3.5}],\"idUsuario\":26,\"clienteEmail\":\"jejew25277@goldvester.com\"}'),(2,'000','Aprobado y completado con exito','APROBADO','2026-10-22 19:03:01.671959','2026-10-22 19:03:46.130821',262,'visa',6.49,792713781671,'447411******2240','60293EB84021454BA93EB84021B54B65','{\"tipoComprobante\":\"FACTURA\",\"metodoPago\":\"TARJETA\",\"clienteRUC\":\"20337564373\",\"clienteDNI\":null,\"clienteNombre\":null,\"clienteRazonSocial\":\"TIENDAS POR DEPARTAMENTO RIPLEY S.A.C.\",\"subtotal\":5.5,\"igv\":0.99,\"total\":6.49,\"detalles\":[{\"idProducto\":1,\"cantidad\":1,\"precioUnitario\":5.5}],\"idUsuario\":1,\"clienteEmail\":\"gdani4l981@gmail.com\"}'),(3,NULL,NULL,'PENDIENTE','2026-10-24 21:41:13.222490',NULL,NULL,'yape-qr',6.49,792896073206,NULL,NULL,'{\"tipoComprobante\":\"BOLETA\",\"metodoPago\":\"YAPE\",\"clienteRUC\":null,\"clienteDNI\":\"71865407\",\"clienteNombre\":\"Cliente Prueba Selenium\",\"clienteRazonSocial\":null,\"subtotal\":5.5,\"igv\":0.99,\"total\":6.49,\"detalles\":[{\"idProducto\":1,\"cantidad\":1,\"precioUnitario\":5.5}],\"idUsuario\":1,\"clienteEmail\":\"gdani4l981@gmail.com\"}'),(4,NULL,NULL,'PENDIENTE','2026-10-24 21:49:22.667822',NULL,NULL,'tarjeta-qr',6.49,792896562666,NULL,NULL,'{\"tipoComprobante\":\"BOLETA\",\"metodoPago\":\"TARJETA\",\"clienteRUC\":null,\"clienteDNI\":\"71865407\",\"clienteNombre\":\"Daniel Guerrero\",\"clienteRazonSocial\":null,\"subtotal\":5.5,\"igv\":0.99,\"total\":6.49,\"detalles\":[{\"idProducto\":1,\"cantidad\":1,\"precioUnitario\":5.5}],\"idUsuario\":1,\"clienteEmail\":\"gdani4l981@gmail.com\"}'),(5,'000','Aprobado y completado con exito','APROBADO','2026-10-24 21:52:06.557963','2026-10-24 21:53:10.750029',263,'visa',6.49,792896726557,'447411******2240','435FB52F356C485C9FB52F356C385C47','{\"tipoComprobante\":\"BOLETA\",\"metodoPago\":\"TARJETA\",\"clienteRUC\":null,\"clienteDNI\":\"71865407\",\"clienteNombre\":\"Daniel Guerrero\",\"clienteRazonSocial\":null,\"subtotal\":5.5,\"igv\":0.99,\"total\":6.49,\"detalles\":[{\"idProducto\":1,\"cantidad\":1,\"precioUnitario\":5.5}],\"idUsuario\":1,\"clienteEmail\":\"gdani4l981@gmail.com\"}'),(6,'000','Aprobado y completado con exito','APROBADO','2026-10-24 21:56:34.754662','2026-10-24 21:57:09.436240',264,'visa',6.49,792896994754,'447411******2240','E09A541F7C134E979A541F7C13CE97CC','{\"tipoComprobante\":\"BOLETA\",\"metodoPago\":\"TARJETA\",\"clienteRUC\":null,\"clienteDNI\":\"71865407\",\"clienteNombre\":\"Daniel Guerrero\",\"clienteRazonSocial\":null,\"subtotal\":5.5,\"igv\":0.99,\"total\":6.49,\"detalles\":[{\"idProducto\":1,\"cantidad\":1,\"precioUnitario\":5.5}],\"idUsuario\":1,\"clienteEmail\":\"gdani4l981@gmail.com\"}');
/*!40000 ALTER TABLE `pago_niubiz` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `presentacion_producto`
--

DROP TABLE IF EXISTS `presentacion_producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `presentacion_producto` (
  `id_presentacion` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id_presentacion`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `presentacion_producto`
--

LOCK TABLES `presentacion_producto` WRITE;
/*!40000 ALTER TABLE `presentacion_producto` DISABLE KEYS */;
INSERT INTO `presentacion_producto` VALUES (1,'Unidad'),(2,'Caja'),(3,'Kilogramo');
/*!40000 ALTER TABLE `presentacion_producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `producto`
--

DROP TABLE IF EXISTS `producto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `producto` (
  `id_producto` int NOT NULL AUTO_INCREMENT,
  `precio_unitario` decimal(10,2) NOT NULL,
  `stock` decimal(10,2) NOT NULL,
  `descripcion` varchar(250) NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `id_categoria` int DEFAULT NULL,
  `id_origen` int DEFAULT NULL,
  `id_presentacion` int DEFAULT NULL,
  `id_fecha_vencimiento` int DEFAULT NULL,
  PRIMARY KEY (`id_producto`),
  KEY `id_categoria` (`id_categoria`),
  KEY `id_origen` (`id_origen`),
  KEY `id_presentacion` (`id_presentacion`),
  KEY `fk_fvencimiento` (`id_fecha_vencimiento`),
  CONSTRAINT `fk_fvencimiento` FOREIGN KEY (`id_fecha_vencimiento`) REFERENCES `f_vencimiento` (`id_fecha_vencimiento`),
  CONSTRAINT `producto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  CONSTRAINT `producto_ibfk_2` FOREIGN KEY (`id_origen`) REFERENCES `origen_producto` (`id_origen`),
  CONSTRAINT `producto_ibfk_3` FOREIGN KEY (`id_presentacion`) REFERENCES `presentacion_producto` (`id_presentacion`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `producto`
--

LOCK TABLES `producto` WRITE;
/*!40000 ALTER TABLE `producto` DISABLE KEYS */;
INSERT INTO `producto` VALUES (1,5.50,97.00,'Manzana dulce de color rojo intenso','Manzana Roja',1,1,3,1),(2,6.00,80.00,'Manzana ácida crujiente','Manzana Verde',1,1,3,1),(3,12.00,48.00,'Fresas frescas y dulces','Fresa',1,1,2,2),(4,3.50,140.00,'Plátano de seda dulce','Plátano',1,1,3,3),(5,4.00,30.00,'Sandía jugosa y refrescante','Sandía',1,1,1,4),(6,5.00,40.00,'Melón dulce y aromático','Melón',1,1,1,5),(7,7.00,60.00,'Pera jugosa y dulce','Pera',1,1,3,6),(8,15.00,45.00,'Uva sin semilla crujiente','Uva Verde',1,2,3,7),(9,18.00,35.00,'Uva roja dulce importada','Uva Roja',1,2,3,7),(10,8.00,70.00,'Mango dulce de fibra corta','Mango',3,1,3,8),(11,6.50,55.00,'Papaya dulce y jugosa','Papaya',3,1,3,9),(12,7.50,40.00,'Piña dulce y refrescante','Piña',3,1,1,10),(13,10.00,35.00,'Maracuyá agridulce','Maracuyá',3,1,3,11),(14,4.50,120.00,'Naranja jugosa y refrescante','Naranja',2,1,3,12),(15,5.00,100.00,'Mandarina dulce fácil de pelar','Mandarina',2,1,3,13),(16,3.00,90.00,'Limón ácido para jugos','Limón',2,1,3,14),(17,6.00,50.00,'Toronja rosada refrescante','Toronja',2,1,1,15),(18,9.00,40.00,'Kiwi verde agridulce','Kiwi',3,2,1,16),(19,8.50,30.00,'Coco fresco con agua','Coco',3,1,1,17),(20,12.50,25.00,'Granada dulce y antioxidante','Granada',1,2,1,18);
/*!40000 ALTER TABLE `producto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol` (
  `id_rol` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) NOT NULL,
  `descripcion` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_rol`),
  UNIQUE KEY `nombre_UNIQUE` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES (3,'ADMIN','Acceso total al sistema'),(4,'VENDEDOR','Solo ventas');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol_modulo`
--

DROP TABLE IF EXISTS `rol_modulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_modulo` (
  `id_rol_modulo` int NOT NULL AUTO_INCREMENT,
  `id_rol` int NOT NULL,
  `id_modulo` int NOT NULL,
  PRIMARY KEY (`id_rol_modulo`),
  KEY `id_modulo_idx` (`id_modulo`),
  KEY `id_rol_idx` (`id_rol`),
  CONSTRAINT `fk_rol_modulo_modulo` FOREIGN KEY (`id_modulo`) REFERENCES `modulo` (`id_modulo`),
  CONSTRAINT `fk_rol_modulo_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_modulo`
--

LOCK TABLES `rol_modulo` WRITE;
/*!40000 ALTER TABLE `rol_modulo` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol_modulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `telefonos`
--

DROP TABLE IF EXISTS `telefonos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `telefonos` (
  `id_telefono` int NOT NULL AUTO_INCREMENT,
  `numero` varchar(20) NOT NULL,
  `id_usuario` int DEFAULT NULL,
  PRIMARY KEY (`id_telefono`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `telefonos_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `telefonos`
--

LOCK TABLES `telefonos` WRITE;
/*!40000 ALTER TABLE `telefonos` DISABLE KEYS */;
INSERT INTO `telefonos` VALUES (11,'945163144',1),(32,'987234095',23),(33,'983627845',24),(34,'984657389',25),(35,'968567574',26);
/*!40000 ALTER TABLE `telefonos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo_documento`
--

DROP TABLE IF EXISTS `tipo_documento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipo_documento` (
  `id_tipo_documento` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `abreviatura` varchar(20) NOT NULL,
  PRIMARY KEY (`id_tipo_documento`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo_documento`
--

LOCK TABLES `tipo_documento` WRITE;
/*!40000 ALTER TABLE `tipo_documento` DISABLE KEYS */;
INSERT INTO `tipo_documento` VALUES (3,'DOCUMENTO NACIONAL DE IDENTIDAD','DNI'),(4,'REGISTRO UNICO DE CONTRIBUYENTES','RUC');
/*!40000 ALTER TABLE `tipo_documento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `id_tipo_documento` int NOT NULL,
  `id_rol` int NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `segundo_nombre` varchar(50) DEFAULT NULL,
  `apellido_pat` varchar(50) NOT NULL,
  `apellido_mat` varchar(50) NOT NULL,
  `correo` varchar(50) NOT NULL,
  `password` varchar(250) NOT NULL,
  `fecha_registro` date NOT NULL,
  `activo` tinyint(1) DEFAULT '1',
  `email_verified` tinyint(1) NOT NULL DEFAULT '0',
  `email_verified_at` datetime DEFAULT NULL,
  `numero_documento` varchar(20) NOT NULL,
  `codigo_postal` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `correo` (`correo`),
  UNIQUE KEY `uk_usuario_documento` (`id_tipo_documento`,`numero_documento`),
  KEY `fk_usuario_tipo_documento1_idx` (`id_tipo_documento`),
  KEY `id_rol_idx` (`id_rol`),
  CONSTRAINT `fk_usuario_tipo_documento1` FOREIGN KEY (`id_tipo_documento`) REFERENCES `tipo_documento` (`id_tipo_documento`),
  CONSTRAINT `id_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,3,3,'Daniel','Elias','Guerrero','Arango','gdani4l981@gmail.com','$2a$10$jsijt489nH8lWOLYkz23Ge/hYz392d9iv./Ewq18cq/.7uGw35QZ.','2026-05-24',1,1,NULL,'71865407',NULL),(23,3,4,'Lucia','','Ramos','Vega','lucia.ramos@pequeventas.pe','$2a$10$56244e68fa4b2e09e052cb74894496c76caa5c16e16d8cfe0fe99','2026-09-01',1,1,'2026-09-01 09:00:00','72897609','150101'),(24,3,4,'Mateo','','Torres','Luna','mateo.torres@pequeventas.pe','$2a$10$808fe335b993f57f311fb08ae88ebadd8afda1578a6ae48d3680e','2026-09-01',1,1,'2026-09-01 09:05:00','68954365','150101'),(25,3,4,'Valeria','','Flores','Rios','valeria.flores@pequeventas.pe','$2a$10$f36916e938068db8954656fdead19d0ae8eb45f407909fa66ac0c','2026-09-01',1,1,'2026-09-01 09:10:00','74565298','150101'),(26,3,4,'Darcy','','Utani','Inca','jejew25277@goldvester.com','$2a$10$QvYk07iXEQDMh2vagRSX7eqeIX0cc3O9rwadGWECXnpsxWIRkGIoe','2026-10-22',1,1,'2026-10-22 18:50:34','41322443','150101');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vendedor`
--

DROP TABLE IF EXISTS `vendedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendedor` (
  `id_vendedor` int NOT NULL,
  PRIMARY KEY (`id_vendedor`),
  CONSTRAINT `fk_vendedor_usuario` FOREIGN KEY (`id_vendedor`) REFERENCES `usuario` (`id_usuario`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendedor`
--

LOCK TABLES `vendedor` WRITE;
/*!40000 ALTER TABLE `vendedor` DISABLE KEYS */;
INSERT INTO `vendedor` VALUES (23),(24),(25),(26);
/*!40000 ALTER TABLE `vendedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venta`
--

DROP TABLE IF EXISTS `venta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venta` (
  `id_venta` int NOT NULL AUTO_INCREMENT,
  `serie` varchar(4) NOT NULL DEFAULT 'B001',
  `numero` int NOT NULL,
  `fecha_anulacion` datetime DEFAULT NULL,
  `motivo_anulacion` varchar(255) DEFAULT NULL,
  `total_pago` decimal(10,2) NOT NULL,
  `moneda` varchar(3) NOT NULL DEFAULT 'PEN',
  `condicion_pago` enum('CONTADO','CREDITO') NOT NULL DEFAULT 'CONTADO',
  `valor_venta` decimal(10,2) NOT NULL DEFAULT '0.00',
  `igv` decimal(10,2) NOT NULL DEFAULT '0.00',
  `tasa_igv` decimal(5,2) NOT NULL DEFAULT '18.00',
  `isc` decimal(10,2) NOT NULL DEFAULT '0.00',
  `otros_tributos` decimal(10,2) NOT NULL DEFAULT '0.00',
  `fecha_venta` datetime NOT NULL,
  `id_usuario` int NOT NULL,
  `tipo_comprobante` enum('BOLETA','FACTURA') NOT NULL,
  `id_cliente` int DEFAULT NULL,
  `id_estado_venta` int NOT NULL,
  `metodo_pago` enum('EFECTIVO','TARJETA','YAPE') NOT NULL,
  PRIMARY KEY (`id_venta`),
  UNIQUE KEY `uk_venta_serie_numero` (`serie`,`numero`),
  KEY `id_usuario` (`id_usuario`),
  KEY `FK_idcliente` (`id_cliente`),
  KEY `id_estado_venta` (`id_estado_venta`),
  CONSTRAINT `FK_idcliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`),
  CONSTRAINT `venta_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `venta_ibfk_2` FOREIGN KEY (`id_estado_venta`) REFERENCES `estado_venta` (`id_estado_venta`)
) ENGINE=InnoDB AUTO_INCREMENT=265 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venta`
--

LOCK TABLES `venta` WRITE;
/*!40000 ALTER TABLE `venta` DISABLE KEYS */;
INSERT INTO `venta` VALUES (1,'F001',1,NULL,NULL,47.20,'PEN','CONTADO',40.00,7.20,18.00,0.00,0.00,'2026-10-18 10:02:00',25,'FACTURA',NULL,6,'YAPE'),(2,'B001',1,NULL,NULL,36.58,'PEN','CONTADO',31.00,5.58,18.00,0.00,0.00,'2026-09-02 14:55:00',23,'BOLETA',NULL,6,'YAPE'),(3,'B001',2,NULL,NULL,159.89,'PEN','CONTADO',135.50,24.39,18.00,0.00,0.00,'2026-10-06 10:34:00',23,'BOLETA',NULL,6,'EFECTIVO'),(4,'B001',3,NULL,NULL,35.40,'PEN','CONTADO',30.00,5.40,18.00,0.00,0.00,'2026-09-17 10:06:00',24,'BOLETA',NULL,6,'EFECTIVO'),(5,'F001',2,NULL,NULL,87.91,'PEN','CONTADO',74.50,13.41,18.00,0.00,0.00,'2026-09-11 17:53:00',23,'FACTURA',NULL,6,'TARJETA'),(6,'B001',4,NULL,NULL,45.43,'PEN','CONTADO',38.50,6.93,18.00,0.00,0.00,'2026-09-05 12:17:00',23,'BOLETA',NULL,6,'EFECTIVO'),(7,'B001',5,NULL,NULL,14.75,'PEN','CONTADO',12.50,2.25,18.00,0.00,0.00,'2026-10-13 11:20:00',24,'BOLETA',NULL,6,'TARJETA'),(8,'B001',6,NULL,NULL,103.25,'PEN','CONTADO',87.50,15.75,18.00,0.00,0.00,'2026-10-02 10:42:00',23,'BOLETA',NULL,6,'EFECTIVO'),(9,'F001',3,NULL,NULL,99.12,'PEN','CONTADO',84.00,15.12,18.00,0.00,0.00,'2026-09-14 08:25:00',24,'FACTURA',NULL,6,'YAPE'),(10,'B001',7,NULL,NULL,26.55,'PEN','CONTADO',22.50,4.05,18.00,0.00,0.00,'2026-10-07 10:13:00',25,'BOLETA',NULL,6,'EFECTIVO'),(11,'B001',8,NULL,NULL,135.70,'PEN','CONTADO',115.00,20.70,18.00,0.00,0.00,'2026-09-27 11:19:00',23,'BOLETA',NULL,6,'YAPE'),(12,'B001',9,NULL,NULL,133.34,'PEN','CONTADO',113.00,20.34,18.00,0.00,0.00,'2026-09-05 19:22:00',24,'BOLETA',NULL,6,'TARJETA'),(13,'F001',4,NULL,NULL,18.88,'PEN','CONTADO',16.00,2.88,18.00,0.00,0.00,'2026-10-17 18:52:00',24,'FACTURA',NULL,6,'EFECTIVO'),(14,'B001',10,NULL,NULL,25.96,'PEN','CONTADO',22.00,3.96,18.00,0.00,0.00,'2026-10-12 15:53:00',24,'BOLETA',NULL,6,'EFECTIVO'),(15,'B001',11,NULL,NULL,50.15,'PEN','CONTADO',42.50,7.65,18.00,0.00,0.00,'2026-10-14 18:55:00',25,'BOLETA',NULL,6,'TARJETA'),(16,'B001',12,NULL,NULL,42.48,'PEN','CONTADO',36.00,6.48,18.00,0.00,0.00,'2026-09-30 19:12:00',24,'BOLETA',NULL,6,'YAPE'),(17,'F001',5,NULL,NULL,56.05,'PEN','CONTADO',47.50,8.55,18.00,0.00,0.00,'2026-09-04 17:03:00',23,'FACTURA',NULL,6,'YAPE'),(18,'B001',13,NULL,NULL,66.08,'PEN','CONTADO',56.00,10.08,18.00,0.00,0.00,'2026-09-11 10:19:00',24,'BOLETA',NULL,6,'EFECTIVO'),(19,'B001',14,NULL,NULL,42.48,'PEN','CONTADO',36.00,6.48,18.00,0.00,0.00,'2026-10-19 15:18:00',25,'BOLETA',NULL,6,'YAPE'),(20,'B001',15,NULL,NULL,165.20,'PEN','CONTADO',140.00,25.20,18.00,0.00,0.00,'2026-09-20 08:15:00',24,'BOLETA',NULL,6,'EFECTIVO'),(21,'F001',6,NULL,NULL,290.28,'PEN','CONTADO',246.00,44.28,18.00,0.00,0.00,'2026-10-20 18:16:00',24,'FACTURA',NULL,6,'EFECTIVO'),(22,'B001',16,NULL,NULL,15.34,'PEN','CONTADO',13.00,2.34,18.00,0.00,0.00,'2026-09-28 11:30:00',25,'BOLETA',NULL,6,'TARJETA'),(23,'B001',17,NULL,NULL,198.24,'PEN','CONTADO',168.00,30.24,18.00,0.00,0.00,'2026-09-18 08:14:00',23,'BOLETA',NULL,6,'TARJETA'),(24,'B001',18,NULL,NULL,107.38,'PEN','CONTADO',91.00,16.38,18.00,0.00,0.00,'2026-09-19 10:20:00',25,'BOLETA',NULL,6,'EFECTIVO'),(25,'F001',7,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-10-11 18:35:00',25,'FACTURA',NULL,6,'EFECTIVO'),(26,'B001',19,NULL,NULL,64.90,'PEN','CONTADO',55.00,9.90,18.00,0.00,0.00,'2026-10-13 17:59:00',25,'BOLETA',NULL,6,'TARJETA'),(27,'B001',20,NULL,NULL,159.89,'PEN','CONTADO',135.50,24.39,18.00,0.00,0.00,'2026-09-21 18:20:00',23,'BOLETA',NULL,6,'YAPE'),(28,'B001',21,NULL,NULL,5.90,'PEN','CONTADO',5.00,0.90,18.00,0.00,0.00,'2026-10-16 08:16:00',23,'BOLETA',NULL,6,'TARJETA'),(29,'F001',8,NULL,NULL,33.04,'PEN','CONTADO',28.00,5.04,18.00,0.00,0.00,'2026-09-08 16:35:00',23,'FACTURA',NULL,6,'YAPE'),(30,'B001',22,NULL,NULL,145.14,'PEN','CONTADO',123.00,22.14,18.00,0.00,0.00,'2026-09-19 14:57:00',23,'BOLETA',NULL,6,'EFECTIVO'),(31,'B001',23,NULL,NULL,23.60,'PEN','CONTADO',20.00,3.60,18.00,0.00,0.00,'2026-10-15 17:11:00',23,'BOLETA',NULL,6,'TARJETA'),(32,'B001',24,NULL,NULL,99.12,'PEN','CONTADO',84.00,15.12,18.00,0.00,0.00,'2026-10-13 10:14:00',23,'BOLETA',NULL,6,'EFECTIVO'),(33,'F001',9,NULL,NULL,111.51,'PEN','CONTADO',94.50,17.01,18.00,0.00,0.00,'2026-10-15 15:49:00',23,'FACTURA',NULL,6,'YAPE'),(34,'B001',25,NULL,NULL,23.60,'PEN','CONTADO',20.00,3.60,18.00,0.00,0.00,'2026-09-12 19:22:00',24,'BOLETA',NULL,6,'EFECTIVO'),(35,'B001',26,NULL,NULL,176.41,'PEN','CONTADO',149.50,26.91,18.00,0.00,0.00,'2026-10-08 19:03:00',23,'BOLETA',NULL,6,'TARJETA'),(36,'B001',27,NULL,NULL,184.08,'PEN','CONTADO',156.00,28.08,18.00,0.00,0.00,'2026-09-08 15:06:00',23,'BOLETA',NULL,6,'EFECTIVO'),(37,'F001',10,NULL,NULL,41.30,'PEN','CONTADO',35.00,6.30,18.00,0.00,0.00,'2026-09-06 11:30:00',24,'FACTURA',NULL,6,'EFECTIVO'),(38,'B001',28,NULL,NULL,49.56,'PEN','CONTADO',42.00,7.56,18.00,0.00,0.00,'2026-10-11 08:17:00',25,'BOLETA',NULL,6,'EFECTIVO'),(39,'B001',29,NULL,NULL,94.40,'PEN','CONTADO',80.00,14.40,18.00,0.00,0.00,'2026-10-05 11:48:00',25,'BOLETA',NULL,6,'YAPE'),(40,'B001',30,NULL,NULL,106.20,'PEN','CONTADO',90.00,16.20,18.00,0.00,0.00,'2026-09-14 14:39:00',23,'BOLETA',NULL,6,'EFECTIVO'),(41,'F001',11,NULL,NULL,79.06,'PEN','CONTADO',67.00,12.06,18.00,0.00,0.00,'2026-09-08 10:59:00',24,'FACTURA',NULL,6,'YAPE'),(42,'B001',31,NULL,NULL,72.57,'PEN','CONTADO',61.50,11.07,18.00,0.00,0.00,'2026-10-08 09:41:00',23,'BOLETA',NULL,6,'YAPE'),(43,'B001',32,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-10-10 08:04:00',23,'BOLETA',NULL,6,'EFECTIVO'),(44,'B001',33,NULL,NULL,38.94,'PEN','CONTADO',33.00,5.94,18.00,0.00,0.00,'2026-10-19 10:28:00',23,'BOLETA',NULL,6,'YAPE'),(45,'F001',12,NULL,NULL,125.08,'PEN','CONTADO',106.00,19.08,18.00,0.00,0.00,'2026-09-27 18:24:00',25,'FACTURA',NULL,6,'EFECTIVO'),(46,'B001',34,NULL,NULL,14.16,'PEN','CONTADO',12.00,2.16,18.00,0.00,0.00,'2026-10-07 19:19:00',23,'BOLETA',NULL,6,'YAPE'),(47,'B001',35,NULL,NULL,95.58,'PEN','CONTADO',81.00,14.58,18.00,0.00,0.00,'2026-10-05 19:58:00',24,'BOLETA',NULL,6,'EFECTIVO'),(48,'B001',36,NULL,NULL,102.66,'PEN','CONTADO',87.00,15.66,18.00,0.00,0.00,'2026-09-04 17:23:00',24,'BOLETA',NULL,6,'EFECTIVO'),(49,'F001',13,NULL,NULL,11.80,'PEN','CONTADO',10.00,1.80,18.00,0.00,0.00,'2026-10-12 11:29:00',24,'FACTURA',NULL,6,'TARJETA'),(50,'B001',37,NULL,NULL,59.00,'PEN','CONTADO',50.00,9.00,18.00,0.00,0.00,'2026-10-03 18:14:00',23,'BOLETA',NULL,6,'TARJETA'),(51,'B001',38,NULL,NULL,60.77,'PEN','CONTADO',51.50,9.27,18.00,0.00,0.00,'2026-09-27 19:49:00',24,'BOLETA',NULL,6,'TARJETA'),(52,'B001',39,NULL,NULL,30.09,'PEN','CONTADO',25.50,4.59,18.00,0.00,0.00,'2026-09-09 11:01:00',23,'BOLETA',NULL,6,'TARJETA'),(53,'F001',14,NULL,NULL,104.43,'PEN','CONTADO',88.50,15.93,18.00,0.00,0.00,'2026-10-17 10:02:00',23,'FACTURA',NULL,6,'EFECTIVO'),(54,'B001',40,NULL,NULL,34.81,'PEN','CONTADO',29.50,5.31,18.00,0.00,0.00,'2026-09-18 12:26:00',23,'BOLETA',NULL,6,'EFECTIVO'),(55,'B001',41,NULL,NULL,127.44,'PEN','CONTADO',108.00,19.44,18.00,0.00,0.00,'2026-09-04 12:49:00',23,'BOLETA',NULL,6,'YAPE'),(56,'B001',42,NULL,NULL,24.78,'PEN','CONTADO',21.00,3.78,18.00,0.00,0.00,'2026-09-02 10:58:00',23,'BOLETA',NULL,6,'EFECTIVO'),(57,'F001',15,NULL,NULL,158.12,'PEN','CONTADO',134.00,24.12,18.00,0.00,0.00,'2026-10-14 11:28:00',23,'FACTURA',NULL,6,'EFECTIVO'),(58,'B001',43,NULL,NULL,23.60,'PEN','CONTADO',20.00,3.60,18.00,0.00,0.00,'2026-10-05 12:26:00',23,'BOLETA',NULL,6,'TARJETA'),(59,'B001',44,NULL,NULL,72.57,'PEN','CONTADO',61.50,11.07,18.00,0.00,0.00,'2026-09-09 18:48:00',25,'BOLETA',NULL,6,'YAPE'),(60,'B001',45,NULL,NULL,82.01,'PEN','CONTADO',69.50,12.51,18.00,0.00,0.00,'2026-10-22 12:56:00',23,'BOLETA',NULL,6,'EFECTIVO'),(61,'F001',16,NULL,NULL,106.20,'PEN','CONTADO',90.00,16.20,18.00,0.00,0.00,'2026-09-02 12:12:00',25,'FACTURA',NULL,6,'TARJETA'),(62,'B001',46,NULL,NULL,78.47,'PEN','CONTADO',66.50,11.97,18.00,0.00,0.00,'2026-09-28 10:16:00',25,'BOLETA',NULL,6,'EFECTIVO'),(63,'B001',47,NULL,NULL,81.42,'PEN','CONTADO',69.00,12.42,18.00,0.00,0.00,'2026-10-16 17:45:00',24,'BOLETA',NULL,6,'YAPE'),(64,'B001',48,NULL,NULL,28.32,'PEN','CONTADO',24.00,4.32,18.00,0.00,0.00,'2026-09-03 10:27:00',24,'BOLETA',NULL,6,'TARJETA'),(65,'F001',17,NULL,NULL,83.78,'PEN','CONTADO',71.00,12.78,18.00,0.00,0.00,'2026-10-07 12:53:00',25,'FACTURA',NULL,6,'EFECTIVO'),(66,'B001',49,NULL,NULL,54.28,'PEN','CONTADO',46.00,8.28,18.00,0.00,0.00,'2026-09-27 14:25:00',25,'BOLETA',NULL,6,'EFECTIVO'),(67,'B001',50,NULL,NULL,21.24,'PEN','CONTADO',18.00,3.24,18.00,0.00,0.00,'2026-10-15 08:34:00',24,'BOLETA',NULL,6,'EFECTIVO'),(68,'B001',51,NULL,NULL,127.44,'PEN','CONTADO',108.00,19.44,18.00,0.00,0.00,'2026-10-16 11:00:00',24,'BOLETA',NULL,6,'TARJETA'),(69,'F001',18,NULL,NULL,194.70,'PEN','CONTADO',165.00,29.70,18.00,0.00,0.00,'2026-09-16 09:28:00',23,'FACTURA',NULL,6,'TARJETA'),(70,'B001',52,NULL,NULL,4.13,'PEN','CONTADO',3.50,0.63,18.00,0.00,0.00,'2026-10-09 19:05:00',23,'BOLETA',NULL,6,'YAPE'),(71,'B001',53,NULL,NULL,61.36,'PEN','CONTADO',52.00,9.36,18.00,0.00,0.00,'2026-10-07 10:34:00',23,'BOLETA',NULL,6,'TARJETA'),(72,'B001',54,NULL,NULL,160.48,'PEN','CONTADO',136.00,24.48,18.00,0.00,0.00,'2026-09-03 09:33:00',23,'BOLETA',NULL,6,'EFECTIVO'),(73,'F001',19,NULL,NULL,59.00,'PEN','CONTADO',50.00,9.00,18.00,0.00,0.00,'2026-10-03 13:52:00',25,'FACTURA',NULL,6,'TARJETA'),(74,'B001',55,NULL,NULL,69.03,'PEN','CONTADO',58.50,10.53,18.00,0.00,0.00,'2026-10-14 14:59:00',25,'BOLETA',NULL,6,'TARJETA'),(75,'B001',56,NULL,NULL,79.06,'PEN','CONTADO',67.00,12.06,18.00,0.00,0.00,'2026-09-30 08:51:00',25,'BOLETA',NULL,6,'EFECTIVO'),(76,'B001',57,NULL,NULL,103.25,'PEN','CONTADO',87.50,15.75,18.00,0.00,0.00,'2026-10-18 16:02:00',24,'BOLETA',NULL,6,'EFECTIVO'),(77,'F001',20,NULL,NULL,47.79,'PEN','CONTADO',40.50,7.29,18.00,0.00,0.00,'2026-10-04 18:15:00',23,'FACTURA',NULL,6,'YAPE'),(78,'B001',58,NULL,NULL,120.36,'PEN','CONTADO',102.00,18.36,18.00,0.00,0.00,'2026-10-07 18:32:00',24,'BOLETA',NULL,6,'YAPE'),(79,'B001',59,NULL,NULL,14.16,'PEN','CONTADO',12.00,2.16,18.00,0.00,0.00,'2026-10-09 12:12:00',25,'BOLETA',NULL,6,'EFECTIVO'),(80,'B001',60,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-10-04 19:48:00',23,'BOLETA',NULL,6,'YAPE'),(81,'F001',21,NULL,NULL,145.14,'PEN','CONTADO',123.00,22.14,18.00,0.00,0.00,'2026-09-16 08:20:00',24,'FACTURA',NULL,6,'YAPE'),(82,'B001',61,NULL,NULL,82.60,'PEN','CONTADO',70.00,12.60,18.00,0.00,0.00,'2026-09-06 14:27:00',24,'BOLETA',NULL,6,'EFECTIVO'),(83,'B001',62,NULL,NULL,72.57,'PEN','CONTADO',61.50,11.07,18.00,0.00,0.00,'2026-09-08 15:38:00',24,'BOLETA',NULL,6,'YAPE'),(84,'B001',63,NULL,NULL,30.09,'PEN','CONTADO',25.50,4.59,18.00,0.00,0.00,'2026-09-09 18:52:00',25,'BOLETA',NULL,6,'EFECTIVO'),(85,'F001',22,NULL,NULL,41.30,'PEN','CONTADO',35.00,6.30,18.00,0.00,0.00,'2026-09-07 15:07:00',25,'FACTURA',NULL,6,'EFECTIVO'),(86,'B001',64,NULL,NULL,119.18,'PEN','CONTADO',101.00,18.18,18.00,0.00,0.00,'2026-10-03 08:13:00',23,'BOLETA',NULL,6,'TARJETA'),(87,'B001',65,NULL,NULL,109.74,'PEN','CONTADO',93.00,16.74,18.00,0.00,0.00,'2026-09-23 13:32:00',23,'BOLETA',NULL,6,'TARJETA'),(88,'B001',66,NULL,NULL,14.16,'PEN','CONTADO',12.00,2.16,18.00,0.00,0.00,'2026-09-12 16:49:00',24,'BOLETA',NULL,6,'EFECTIVO'),(89,'F001',23,NULL,NULL,123.90,'PEN','CONTADO',105.00,18.90,18.00,0.00,0.00,'2026-09-14 19:14:00',23,'FACTURA',NULL,6,'YAPE'),(90,'B001',67,NULL,NULL,97.35,'PEN','CONTADO',82.50,14.85,18.00,0.00,0.00,'2026-09-05 14:21:00',23,'BOLETA',NULL,6,'EFECTIVO'),(91,'B001',68,NULL,NULL,56.64,'PEN','CONTADO',48.00,8.64,18.00,0.00,0.00,'2026-10-21 13:08:00',24,'BOLETA',NULL,6,'YAPE'),(92,'B001',69,NULL,NULL,55.46,'PEN','CONTADO',47.00,8.46,18.00,0.00,0.00,'2026-10-19 11:55:00',23,'BOLETA',NULL,6,'EFECTIVO'),(93,'F001',24,NULL,NULL,108.56,'PEN','CONTADO',92.00,16.56,18.00,0.00,0.00,'2026-10-17 18:44:00',24,'FACTURA',NULL,6,'EFECTIVO'),(94,'B001',70,NULL,NULL,7.08,'PEN','CONTADO',6.00,1.08,18.00,0.00,0.00,'2026-10-16 16:48:00',25,'BOLETA',NULL,6,'YAPE'),(95,'B001',71,NULL,NULL,113.28,'PEN','CONTADO',96.00,17.28,18.00,0.00,0.00,'2026-10-10 12:31:00',23,'BOLETA',NULL,6,'YAPE'),(96,'B001',72,NULL,NULL,86.14,'PEN','CONTADO',73.00,13.14,18.00,0.00,0.00,'2026-09-30 13:01:00',25,'BOLETA',NULL,6,'TARJETA'),(97,'F001',25,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-10-22 13:11:00',25,'FACTURA',NULL,6,'TARJETA'),(98,'B001',73,NULL,NULL,48.38,'PEN','CONTADO',41.00,7.38,18.00,0.00,0.00,'2026-09-03 13:56:00',23,'BOLETA',NULL,6,'EFECTIVO'),(99,'B001',74,NULL,NULL,115.64,'PEN','CONTADO',98.00,17.64,18.00,0.00,0.00,'2026-10-03 11:36:00',23,'BOLETA',NULL,6,'EFECTIVO'),(100,'B001',75,NULL,NULL,23.60,'PEN','CONTADO',20.00,3.60,18.00,0.00,0.00,'2026-09-15 14:55:00',25,'BOLETA',NULL,6,'EFECTIVO'),(101,'F001',26,NULL,NULL,66.08,'PEN','CONTADO',56.00,10.08,18.00,0.00,0.00,'2026-09-09 13:49:00',24,'FACTURA',NULL,6,'TARJETA'),(102,'B001',76,NULL,NULL,60.18,'PEN','CONTADO',51.00,9.18,18.00,0.00,0.00,'2026-10-09 15:02:00',24,'BOLETA',NULL,6,'YAPE'),(103,'B001',77,NULL,NULL,46.02,'PEN','CONTADO',39.00,7.02,18.00,0.00,0.00,'2026-09-21 18:56:00',23,'BOLETA',NULL,6,'TARJETA'),(104,'B001',78,NULL,NULL,88.50,'PEN','CONTADO',75.00,13.50,18.00,0.00,0.00,'2026-09-12 17:46:00',24,'BOLETA',NULL,6,'EFECTIVO'),(105,'F001',27,NULL,NULL,110.33,'PEN','CONTADO',93.50,16.83,18.00,0.00,0.00,'2026-09-10 10:51:00',24,'FACTURA',NULL,6,'EFECTIVO'),(106,'B001',79,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-10-06 14:18:00',25,'BOLETA',NULL,6,'EFECTIVO'),(107,'B001',80,NULL,NULL,35.99,'PEN','CONTADO',30.50,5.49,18.00,0.00,0.00,'2026-09-18 09:42:00',23,'BOLETA',NULL,6,'YAPE'),(108,'B001',81,NULL,NULL,41.30,'PEN','CONTADO',35.00,6.30,18.00,0.00,0.00,'2026-09-17 18:40:00',23,'BOLETA',NULL,6,'YAPE'),(109,'F001',28,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-10-01 17:55:00',25,'FACTURA',NULL,6,'TARJETA'),(110,'B001',82,NULL,NULL,16.52,'PEN','CONTADO',14.00,2.52,18.00,0.00,0.00,'2026-10-14 12:34:00',23,'BOLETA',NULL,6,'EFECTIVO'),(111,'B001',83,NULL,NULL,39.53,'PEN','CONTADO',33.50,6.03,18.00,0.00,0.00,'2026-10-16 09:42:00',24,'BOLETA',NULL,6,'YAPE'),(112,'B001',84,NULL,NULL,35.40,'PEN','CONTADO',30.00,5.40,18.00,0.00,0.00,'2026-09-04 09:20:00',23,'BOLETA',NULL,6,'TARJETA'),(113,'F001',29,NULL,NULL,83.78,'PEN','CONTADO',71.00,12.78,18.00,0.00,0.00,'2026-09-14 18:52:00',25,'FACTURA',NULL,6,'YAPE'),(114,'B001',85,NULL,NULL,113.28,'PEN','CONTADO',96.00,17.28,18.00,0.00,0.00,'2026-10-01 10:48:00',23,'BOLETA',NULL,6,'EFECTIVO'),(115,'B001',86,NULL,NULL,29.50,'PEN','CONTADO',25.00,4.50,18.00,0.00,0.00,'2026-10-15 15:22:00',25,'BOLETA',NULL,6,'EFECTIVO'),(116,'B001',87,NULL,NULL,79.65,'PEN','CONTADO',67.50,12.15,18.00,0.00,0.00,'2026-10-21 12:03:00',24,'BOLETA',NULL,6,'YAPE'),(117,'F001',30,NULL,NULL,155.76,'PEN','CONTADO',132.00,23.76,18.00,0.00,0.00,'2026-09-17 14:19:00',25,'FACTURA',NULL,6,'EFECTIVO'),(118,'B001',88,NULL,NULL,47.20,'PEN','CONTADO',40.00,7.20,18.00,0.00,0.00,'2026-10-20 12:37:00',25,'BOLETA',NULL,6,'EFECTIVO'),(119,'B001',89,NULL,NULL,29.50,'PEN','CONTADO',25.00,4.50,18.00,0.00,0.00,'2026-09-08 19:08:00',23,'BOLETA',NULL,6,'EFECTIVO'),(120,'B001',90,NULL,NULL,100.89,'PEN','CONTADO',85.50,15.39,18.00,0.00,0.00,'2026-10-11 17:35:00',23,'BOLETA',NULL,6,'TARJETA'),(121,'F001',31,NULL,NULL,88.50,'PEN','CONTADO',75.00,13.50,18.00,0.00,0.00,'2026-10-21 10:59:00',25,'FACTURA',NULL,6,'TARJETA'),(122,'B001',91,NULL,NULL,35.40,'PEN','CONTADO',30.00,5.40,18.00,0.00,0.00,'2026-09-01 11:34:00',24,'BOLETA',NULL,6,'TARJETA'),(123,'B001',92,NULL,NULL,99.12,'PEN','CONTADO',84.00,15.12,18.00,0.00,0.00,'2026-09-07 08:58:00',25,'BOLETA',NULL,6,'TARJETA'),(124,'B001',93,NULL,NULL,50.15,'PEN','CONTADO',42.50,7.65,18.00,0.00,0.00,'2026-10-04 17:29:00',24,'BOLETA',NULL,6,'EFECTIVO'),(125,'F001',32,NULL,NULL,112.69,'PEN','CONTADO',95.50,17.19,18.00,0.00,0.00,'2026-09-08 13:30:00',24,'FACTURA',NULL,6,'TARJETA'),(126,'B001',94,NULL,NULL,220.07,'PEN','CONTADO',186.50,33.57,18.00,0.00,0.00,'2026-09-22 17:34:00',24,'BOLETA',NULL,6,'YAPE'),(127,'B001',95,NULL,NULL,11.80,'PEN','CONTADO',10.00,1.80,18.00,0.00,0.00,'2026-09-16 10:03:00',25,'BOLETA',NULL,6,'EFECTIVO'),(128,'B001',96,NULL,NULL,67.26,'PEN','CONTADO',57.00,10.26,18.00,0.00,0.00,'2026-10-17 12:06:00',23,'BOLETA',NULL,6,'YAPE'),(129,'F001',33,NULL,NULL,73.75,'PEN','CONTADO',62.50,11.25,18.00,0.00,0.00,'2026-09-01 08:11:00',23,'FACTURA',NULL,6,'EFECTIVO'),(130,'B001',97,NULL,NULL,11.80,'PEN','CONTADO',10.00,1.80,18.00,0.00,0.00,'2026-10-16 13:41:00',23,'BOLETA',NULL,6,'EFECTIVO'),(131,'B001',98,NULL,NULL,82.60,'PEN','CONTADO',70.00,12.60,18.00,0.00,0.00,'2026-10-14 16:19:00',23,'BOLETA',NULL,6,'TARJETA'),(132,'B001',99,NULL,NULL,74.93,'PEN','CONTADO',63.50,11.43,18.00,0.00,0.00,'2026-09-14 11:43:00',23,'BOLETA',NULL,6,'EFECTIVO'),(133,'F001',34,NULL,NULL,9.44,'PEN','CONTADO',8.00,1.44,18.00,0.00,0.00,'2026-10-10 10:57:00',25,'FACTURA',NULL,6,'EFECTIVO'),(134,'B001',100,NULL,NULL,125.08,'PEN','CONTADO',106.00,19.08,18.00,0.00,0.00,'2026-09-29 08:58:00',23,'BOLETA',NULL,6,'YAPE'),(135,'B001',101,NULL,NULL,71.39,'PEN','CONTADO',60.50,10.89,18.00,0.00,0.00,'2026-10-21 15:27:00',25,'BOLETA',NULL,6,'TARJETA'),(136,'B001',102,NULL,NULL,12.98,'PEN','CONTADO',11.00,1.98,18.00,0.00,0.00,'2026-10-03 09:09:00',23,'BOLETA',NULL,6,'TARJETA'),(137,'F001',35,NULL,NULL,53.10,'PEN','CONTADO',45.00,8.10,18.00,0.00,0.00,'2026-09-03 16:43:00',23,'FACTURA',NULL,6,'TARJETA'),(138,'B001',103,NULL,NULL,125.08,'PEN','CONTADO',106.00,19.08,18.00,0.00,0.00,'2026-10-18 10:38:00',25,'BOLETA',NULL,6,'EFECTIVO'),(139,'B001',104,NULL,NULL,37.17,'PEN','CONTADO',31.50,5.67,18.00,0.00,0.00,'2026-09-26 08:56:00',25,'BOLETA',NULL,6,'EFECTIVO'),(140,'B001',105,NULL,NULL,102.66,'PEN','CONTADO',87.00,15.66,18.00,0.00,0.00,'2026-10-17 17:33:00',24,'BOLETA',NULL,6,'TARJETA'),(141,'F001',36,NULL,NULL,72.57,'PEN','CONTADO',61.50,11.07,18.00,0.00,0.00,'2026-09-17 19:22:00',24,'FACTURA',NULL,6,'TARJETA'),(142,'B001',106,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-09-27 13:24:00',23,'BOLETA',NULL,6,'EFECTIVO'),(143,'B001',107,NULL,NULL,36.58,'PEN','CONTADO',31.00,5.58,18.00,0.00,0.00,'2026-10-03 14:23:00',23,'BOLETA',NULL,6,'TARJETA'),(144,'B001',108,NULL,NULL,40.12,'PEN','CONTADO',34.00,6.12,18.00,0.00,0.00,'2026-10-14 10:18:00',25,'BOLETA',NULL,6,'EFECTIVO'),(145,'F001',37,NULL,NULL,42.48,'PEN','CONTADO',36.00,6.48,18.00,0.00,0.00,'2026-09-06 15:11:00',24,'FACTURA',NULL,6,'YAPE'),(146,'B001',109,NULL,NULL,47.20,'PEN','CONTADO',40.00,7.20,18.00,0.00,0.00,'2026-10-06 08:45:00',23,'BOLETA',NULL,6,'EFECTIVO'),(147,'B001',110,NULL,NULL,64.90,'PEN','CONTADO',55.00,9.90,18.00,0.00,0.00,'2026-09-02 16:23:00',23,'BOLETA',NULL,6,'YAPE'),(148,'B001',111,NULL,NULL,24.78,'PEN','CONTADO',21.00,3.78,18.00,0.00,0.00,'2026-09-17 09:50:00',25,'BOLETA',NULL,6,'YAPE'),(149,'F001',38,NULL,NULL,138.06,'PEN','CONTADO',117.00,21.06,18.00,0.00,0.00,'2026-10-13 12:54:00',24,'FACTURA',NULL,6,'TARJETA'),(150,'B001',112,NULL,NULL,144.55,'PEN','CONTADO',122.50,22.05,18.00,0.00,0.00,'2026-09-12 14:39:00',24,'BOLETA',NULL,6,'TARJETA'),(151,'B001',113,NULL,NULL,4.72,'PEN','CONTADO',4.00,0.72,18.00,0.00,0.00,'2026-10-12 14:42:00',23,'BOLETA',NULL,6,'TARJETA'),(152,'B001',114,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-09-04 08:15:00',23,'BOLETA',NULL,6,'EFECTIVO'),(153,'F001',39,NULL,NULL,143.96,'PEN','CONTADO',122.00,21.96,18.00,0.00,0.00,'2026-10-08 14:52:00',23,'FACTURA',NULL,6,'EFECTIVO'),(154,'B001',115,NULL,NULL,11.80,'PEN','CONTADO',10.00,1.80,18.00,0.00,0.00,'2026-09-07 10:51:00',23,'BOLETA',NULL,6,'EFECTIVO'),(155,'B001',116,NULL,NULL,64.31,'PEN','CONTADO',54.50,9.81,18.00,0.00,0.00,'2026-10-07 15:12:00',23,'BOLETA',NULL,6,'YAPE'),(156,'B001',117,NULL,NULL,106.79,'PEN','CONTADO',90.50,16.29,18.00,0.00,0.00,'2026-09-03 11:00:00',24,'BOLETA',NULL,6,'YAPE'),(157,'F001',40,NULL,NULL,37.17,'PEN','CONTADO',31.50,5.67,18.00,0.00,0.00,'2026-09-05 13:29:00',23,'FACTURA',NULL,6,'TARJETA'),(158,'B001',118,NULL,NULL,198.24,'PEN','CONTADO',168.00,30.24,18.00,0.00,0.00,'2026-10-16 11:18:00',24,'BOLETA',NULL,6,'YAPE'),(159,'B001',119,NULL,NULL,83.19,'PEN','CONTADO',70.50,12.69,18.00,0.00,0.00,'2026-09-16 09:37:00',23,'BOLETA',NULL,6,'YAPE'),(160,'B001',120,NULL,NULL,3.54,'PEN','CONTADO',3.00,0.54,18.00,0.00,0.00,'2026-10-03 19:54:00',23,'BOLETA',NULL,6,'EFECTIVO'),(161,'F001',41,NULL,NULL,67.26,'PEN','CONTADO',57.00,10.26,18.00,0.00,0.00,'2026-10-21 19:23:00',23,'FACTURA',NULL,6,'YAPE'),(162,'B001',121,NULL,NULL,77.88,'PEN','CONTADO',66.00,11.88,18.00,0.00,0.00,'2026-10-19 14:02:00',23,'BOLETA',NULL,6,'TARJETA'),(163,'B001',122,NULL,NULL,103.25,'PEN','CONTADO',87.50,15.75,18.00,0.00,0.00,'2026-10-17 17:22:00',23,'BOLETA',NULL,6,'EFECTIVO'),(164,'B001',123,NULL,NULL,54.87,'PEN','CONTADO',46.50,8.37,18.00,0.00,0.00,'2026-09-26 15:09:00',24,'BOLETA',NULL,6,'YAPE'),(165,'F001',42,NULL,NULL,52.51,'PEN','CONTADO',44.50,8.01,18.00,0.00,0.00,'2026-10-10 10:10:00',25,'FACTURA',NULL,6,'YAPE'),(166,'B001',124,NULL,NULL,8.85,'PEN','CONTADO',7.50,1.35,18.00,0.00,0.00,'2026-10-12 15:07:00',25,'BOLETA',NULL,6,'YAPE'),(167,'B001',125,NULL,NULL,53.10,'PEN','CONTADO',45.00,8.10,18.00,0.00,0.00,'2026-10-18 08:36:00',25,'BOLETA',NULL,6,'EFECTIVO'),(168,'B001',126,NULL,NULL,54.87,'PEN','CONTADO',46.50,8.37,18.00,0.00,0.00,'2026-09-07 14:58:00',23,'BOLETA',NULL,6,'YAPE'),(169,'F001',43,NULL,NULL,35.40,'PEN','CONTADO',30.00,5.40,18.00,0.00,0.00,'2026-09-05 18:02:00',23,'FACTURA',NULL,6,'TARJETA'),(170,'B001',127,NULL,NULL,38.94,'PEN','CONTADO',33.00,5.94,18.00,0.00,0.00,'2026-09-26 15:27:00',24,'BOLETA',NULL,6,'TARJETA'),(171,'B001',128,NULL,NULL,162.25,'PEN','CONTADO',137.50,24.75,18.00,0.00,0.00,'2026-10-02 12:09:00',24,'BOLETA',NULL,6,'TARJETA'),(172,'B001',129,NULL,NULL,106.20,'PEN','CONTADO',90.00,16.20,18.00,0.00,0.00,'2026-09-22 14:44:00',23,'BOLETA',NULL,6,'YAPE'),(173,'F001',44,NULL,NULL,74.34,'PEN','CONTADO',63.00,11.34,18.00,0.00,0.00,'2026-10-10 19:54:00',23,'FACTURA',NULL,6,'YAPE'),(174,'B001',130,NULL,NULL,126.26,'PEN','CONTADO',107.00,19.26,18.00,0.00,0.00,'2026-09-17 14:09:00',23,'BOLETA',NULL,6,'EFECTIVO'),(175,'B001',131,NULL,NULL,40.12,'PEN','CONTADO',34.00,6.12,18.00,0.00,0.00,'2026-09-27 19:38:00',23,'BOLETA',NULL,6,'TARJETA'),(176,'B001',132,NULL,NULL,30.68,'PEN','CONTADO',26.00,4.68,18.00,0.00,0.00,'2026-09-05 11:12:00',23,'BOLETA',NULL,6,'TARJETA'),(177,'F001',45,NULL,NULL,89.68,'PEN','CONTADO',76.00,13.68,18.00,0.00,0.00,'2026-10-09 19:46:00',25,'FACTURA',NULL,6,'YAPE'),(178,'B001',133,NULL,NULL,21.24,'PEN','CONTADO',18.00,3.24,18.00,0.00,0.00,'2026-09-04 09:00:00',25,'BOLETA',NULL,6,'YAPE'),(179,'B001',134,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-09-26 14:17:00',25,'BOLETA',NULL,6,'TARJETA'),(180,'B001',135,NULL,NULL,114.46,'PEN','CONTADO',97.00,17.46,18.00,0.00,0.00,'2026-09-07 16:07:00',24,'BOLETA',NULL,6,'TARJETA'),(181,'F001',46,NULL,NULL,24.78,'PEN','CONTADO',21.00,3.78,18.00,0.00,0.00,'2026-10-19 10:19:00',25,'FACTURA',NULL,6,'TARJETA'),(182,'B001',136,NULL,NULL,49.56,'PEN','CONTADO',42.00,7.56,18.00,0.00,0.00,'2026-09-27 08:01:00',23,'BOLETA',NULL,6,'TARJETA'),(183,'B001',137,NULL,NULL,71.39,'PEN','CONTADO',60.50,10.89,18.00,0.00,0.00,'2026-09-01 09:36:00',25,'BOLETA',NULL,6,'EFECTIVO'),(184,'B001',138,NULL,NULL,8.85,'PEN','CONTADO',7.50,1.35,18.00,0.00,0.00,'2026-09-20 10:11:00',24,'BOLETA',NULL,6,'TARJETA'),(185,'F001',47,NULL,NULL,50.15,'PEN','CONTADO',42.50,7.65,18.00,0.00,0.00,'2026-09-26 17:36:00',24,'FACTURA',NULL,6,'TARJETA'),(186,'B001',139,NULL,NULL,140.42,'PEN','CONTADO',119.00,21.42,18.00,0.00,0.00,'2026-09-28 19:07:00',25,'BOLETA',NULL,6,'EFECTIVO'),(187,'B001',140,NULL,NULL,88.50,'PEN','CONTADO',75.00,13.50,18.00,0.00,0.00,'2026-09-14 19:13:00',25,'BOLETA',NULL,6,'EFECTIVO'),(188,'B001',141,NULL,NULL,27.73,'PEN','CONTADO',23.50,4.23,18.00,0.00,0.00,'2026-10-15 15:35:00',24,'BOLETA',NULL,6,'TARJETA'),(189,'F001',48,NULL,NULL,135.70,'PEN','CONTADO',115.00,20.70,18.00,0.00,0.00,'2026-09-15 17:09:00',25,'FACTURA',NULL,6,'EFECTIVO'),(190,'B001',142,NULL,NULL,53.10,'PEN','CONTADO',45.00,8.10,18.00,0.00,0.00,'2026-09-28 17:05:00',23,'BOLETA',NULL,6,'EFECTIVO'),(191,'B001',143,NULL,NULL,81.42,'PEN','CONTADO',69.00,12.42,18.00,0.00,0.00,'2026-10-08 16:32:00',23,'BOLETA',NULL,6,'YAPE'),(192,'B001',144,NULL,NULL,90.86,'PEN','CONTADO',77.00,13.86,18.00,0.00,0.00,'2026-09-24 11:54:00',25,'BOLETA',NULL,6,'YAPE'),(193,'F001',49,NULL,NULL,49.56,'PEN','CONTADO',42.00,7.56,18.00,0.00,0.00,'2026-10-08 14:07:00',25,'FACTURA',NULL,6,'TARJETA'),(194,'B001',145,NULL,NULL,63.72,'PEN','CONTADO',54.00,9.72,18.00,0.00,0.00,'2026-10-21 09:36:00',24,'BOLETA',NULL,6,'TARJETA'),(195,'B001',146,NULL,NULL,89.68,'PEN','CONTADO',76.00,13.68,18.00,0.00,0.00,'2026-09-09 09:28:00',24,'BOLETA',NULL,6,'EFECTIVO'),(196,'B001',147,NULL,NULL,10.62,'PEN','CONTADO',9.00,1.62,18.00,0.00,0.00,'2026-09-27 13:23:00',23,'BOLETA',NULL,6,'TARJETA'),(197,'F001',50,NULL,NULL,82.60,'PEN','CONTADO',70.00,12.60,18.00,0.00,0.00,'2026-10-07 13:20:00',25,'FACTURA',NULL,6,'YAPE'),(198,'B001',148,NULL,NULL,270.81,'PEN','CONTADO',229.50,41.31,18.00,0.00,0.00,'2026-10-04 18:14:00',25,'BOLETA',NULL,6,'TARJETA'),(199,'B001',149,NULL,NULL,18.88,'PEN','CONTADO',16.00,2.88,18.00,0.00,0.00,'2026-10-10 08:02:00',25,'BOLETA',NULL,6,'YAPE'),(200,'B001',150,NULL,NULL,134.52,'PEN','CONTADO',114.00,20.52,18.00,0.00,0.00,'2026-09-16 15:04:00',24,'BOLETA',NULL,6,'TARJETA'),(201,'F001',51,NULL,NULL,107.38,'PEN','CONTADO',91.00,16.38,18.00,0.00,0.00,'2026-09-02 09:52:00',24,'FACTURA',NULL,6,'EFECTIVO'),(202,'B001',151,NULL,NULL,18.88,'PEN','CONTADO',16.00,2.88,18.00,0.00,0.00,'2026-09-08 19:01:00',24,'BOLETA',NULL,6,'TARJETA'),(203,'B001',152,NULL,NULL,46.02,'PEN','CONTADO',39.00,7.02,18.00,0.00,0.00,'2026-09-14 10:37:00',24,'BOLETA',NULL,6,'YAPE'),(204,'B001',153,NULL,NULL,205.32,'PEN','CONTADO',174.00,31.32,18.00,0.00,0.00,'2026-10-13 16:03:00',23,'BOLETA',NULL,6,'EFECTIVO'),(205,'F001',52,NULL,NULL,24.78,'PEN','CONTADO',21.00,3.78,18.00,0.00,0.00,'2026-10-03 14:32:00',25,'FACTURA',NULL,6,'YAPE'),(206,'B001',154,NULL,NULL,138.06,'PEN','CONTADO',117.00,21.06,18.00,0.00,0.00,'2026-09-27 13:22:00',24,'BOLETA',NULL,6,'TARJETA'),(207,'B001',155,NULL,NULL,90.27,'PEN','CONTADO',76.50,13.77,18.00,0.00,0.00,'2026-09-09 13:08:00',25,'BOLETA',NULL,6,'TARJETA'),(208,'B001',156,NULL,NULL,26.55,'PEN','CONTADO',22.50,4.05,18.00,0.00,0.00,'2026-09-10 13:54:00',23,'BOLETA',NULL,6,'YAPE'),(209,'F001',53,NULL,NULL,53.10,'PEN','CONTADO',45.00,8.10,18.00,0.00,0.00,'2026-10-10 12:35:00',23,'FACTURA',NULL,6,'EFECTIVO'),(210,'B001',157,NULL,NULL,47.20,'PEN','CONTADO',40.00,7.20,18.00,0.00,0.00,'2026-09-07 15:32:00',23,'BOLETA',NULL,6,'EFECTIVO'),(211,'B001',158,NULL,NULL,28.91,'PEN','CONTADO',24.50,4.41,18.00,0.00,0.00,'2026-09-17 19:17:00',24,'BOLETA',NULL,6,'EFECTIVO'),(212,'B001',159,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-09-07 11:31:00',24,'BOLETA',NULL,6,'EFECTIVO'),(213,'F001',54,NULL,NULL,252.52,'PEN','CONTADO',214.00,38.52,18.00,0.00,0.00,'2026-09-17 16:41:00',24,'FACTURA',NULL,6,'EFECTIVO'),(214,'B001',160,NULL,NULL,41.30,'PEN','CONTADO',35.00,6.30,18.00,0.00,0.00,'2026-09-28 11:50:00',24,'BOLETA',NULL,6,'YAPE'),(215,'B001',161,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-10-20 08:29:00',24,'BOLETA',NULL,6,'YAPE'),(216,'B001',162,NULL,NULL,87.32,'PEN','CONTADO',74.00,13.32,18.00,0.00,0.00,'2026-09-28 09:15:00',23,'BOLETA',NULL,6,'TARJETA'),(217,'F001',55,NULL,NULL,70.21,'PEN','CONTADO',59.50,10.71,18.00,0.00,0.00,'2026-09-22 11:48:00',23,'FACTURA',NULL,6,'EFECTIVO'),(218,'B001',163,NULL,NULL,40.71,'PEN','CONTADO',34.50,6.21,18.00,0.00,0.00,'2026-10-03 12:41:00',25,'BOLETA',NULL,6,'EFECTIVO'),(219,'B001',164,NULL,NULL,201.78,'PEN','CONTADO',171.00,30.78,18.00,0.00,0.00,'2026-09-19 13:18:00',23,'BOLETA',NULL,6,'TARJETA'),(220,'B001',165,NULL,NULL,6.49,'PEN','CONTADO',5.50,0.99,18.00,0.00,0.00,'2026-10-12 16:47:00',23,'BOLETA',NULL,6,'EFECTIVO'),(221,'F001',56,NULL,NULL,29.50,'PEN','CONTADO',25.00,4.50,18.00,0.00,0.00,'2026-09-24 09:54:00',23,'FACTURA',NULL,6,'YAPE'),(222,'B001',166,NULL,NULL,76.70,'PEN','CONTADO',65.00,11.70,18.00,0.00,0.00,'2026-09-02 18:25:00',25,'BOLETA',NULL,6,'YAPE'),(223,'B001',167,NULL,NULL,23.60,'PEN','CONTADO',20.00,3.60,18.00,0.00,0.00,'2026-10-22 11:43:00',23,'BOLETA',NULL,6,'EFECTIVO'),(224,'B001',168,NULL,NULL,148.68,'PEN','CONTADO',126.00,22.68,18.00,0.00,0.00,'2026-09-25 11:14:00',23,'BOLETA',NULL,6,'TARJETA'),(225,'F001',57,NULL,NULL,70.21,'PEN','CONTADO',59.50,10.71,18.00,0.00,0.00,'2026-10-21 11:37:00',24,'FACTURA',NULL,6,'EFECTIVO'),(226,'B001',169,NULL,NULL,18.88,'PEN','CONTADO',16.00,2.88,18.00,0.00,0.00,'2026-10-03 11:04:00',23,'BOLETA',NULL,6,'EFECTIVO'),(227,'B001',170,NULL,NULL,52.51,'PEN','CONTADO',44.50,8.01,18.00,0.00,0.00,'2026-09-19 08:57:00',23,'BOLETA',NULL,6,'YAPE'),(228,'B001',171,NULL,NULL,125.08,'PEN','CONTADO',106.00,19.08,18.00,0.00,0.00,'2026-09-24 08:51:00',25,'BOLETA',NULL,6,'YAPE'),(229,'F001',58,NULL,NULL,5.90,'PEN','CONTADO',5.00,0.90,18.00,0.00,0.00,'2026-09-06 15:16:00',24,'FACTURA',NULL,6,'EFECTIVO'),(230,'B001',172,NULL,NULL,67.85,'PEN','CONTADO',57.50,10.35,18.00,0.00,0.00,'2026-09-29 11:05:00',24,'BOLETA',NULL,6,'EFECTIVO'),(231,'B001',173,NULL,NULL,71.39,'PEN','CONTADO',60.50,10.89,18.00,0.00,0.00,'2026-09-27 09:21:00',25,'BOLETA',NULL,6,'YAPE'),(232,'B001',174,NULL,NULL,17.70,'PEN','CONTADO',15.00,2.70,18.00,0.00,0.00,'2026-09-29 09:22:00',23,'BOLETA',NULL,6,'EFECTIVO'),(233,'F001',59,NULL,NULL,156.35,'PEN','CONTADO',132.50,23.85,18.00,0.00,0.00,'2026-09-11 15:13:00',24,'FACTURA',NULL,6,'EFECTIVO'),(234,'B001',175,NULL,NULL,152.22,'PEN','CONTADO',129.00,23.22,18.00,0.00,0.00,'2026-09-06 12:52:00',24,'BOLETA',NULL,6,'EFECTIVO'),(235,'B001',176,NULL,NULL,9.44,'PEN','CONTADO',8.00,1.44,18.00,0.00,0.00,'2026-09-04 19:38:00',25,'BOLETA',NULL,6,'EFECTIVO'),(236,'B001',177,NULL,NULL,54.28,'PEN','CONTADO',46.00,8.28,18.00,0.00,0.00,'2026-09-10 17:25:00',23,'BOLETA',NULL,6,'TARJETA'),(237,'F001',60,NULL,NULL,187.62,'PEN','CONTADO',159.00,28.62,18.00,0.00,0.00,'2026-10-10 17:04:00',25,'FACTURA',NULL,6,'EFECTIVO'),(238,'B001',178,NULL,NULL,70.80,'PEN','CONTADO',60.00,10.80,18.00,0.00,0.00,'2026-10-01 15:35:00',24,'BOLETA',NULL,6,'TARJETA'),(239,'B001',179,NULL,NULL,109.15,'PEN','CONTADO',92.50,16.65,18.00,0.00,0.00,'2026-09-17 12:09:00',23,'BOLETA',NULL,6,'TARJETA'),(240,'B001',180,NULL,NULL,41.89,'PEN','CONTADO',35.50,6.39,18.00,0.00,0.00,'2026-09-16 10:49:00',23,'BOLETA',NULL,6,'YAPE'),(241,'F001',61,NULL,NULL,37.76,'PEN','CONTADO',32.00,5.76,18.00,0.00,0.00,'2026-10-04 16:31:00',25,'FACTURA',NULL,6,'YAPE'),(242,'B001',181,NULL,NULL,33.63,'PEN','CONTADO',28.50,5.13,18.00,0.00,0.00,'2026-09-20 18:29:00',23,'BOLETA',NULL,6,'EFECTIVO'),(243,'B001',182,NULL,NULL,163.43,'PEN','CONTADO',138.50,24.93,18.00,0.00,0.00,'2026-10-16 11:12:00',24,'BOLETA',NULL,6,'TARJETA'),(244,'B001',183,NULL,NULL,127.44,'PEN','CONTADO',108.00,19.44,18.00,0.00,0.00,'2026-09-03 15:28:00',24,'BOLETA',NULL,6,'TARJETA'),(245,'F001',62,NULL,NULL,8.85,'PEN','CONTADO',7.50,1.35,18.00,0.00,0.00,'2026-09-05 17:46:00',24,'FACTURA',NULL,6,'EFECTIVO'),(246,'B001',184,NULL,NULL,155.76,'PEN','CONTADO',132.00,23.76,18.00,0.00,0.00,'2026-09-03 18:44:00',25,'BOLETA',NULL,6,'EFECTIVO'),(247,'B001',185,NULL,NULL,12.98,'PEN','CONTADO',11.00,1.98,18.00,0.00,0.00,'2026-09-25 14:41:00',25,'BOLETA',NULL,6,'YAPE'),(248,'B001',186,NULL,NULL,87.32,'PEN','CONTADO',74.00,13.32,18.00,0.00,0.00,'2026-10-20 12:09:00',23,'BOLETA',NULL,6,'YAPE'),(249,'F001',63,NULL,NULL,199.42,'PEN','CONTADO',169.00,30.42,18.00,0.00,0.00,'2026-10-14 10:37:00',25,'FACTURA',NULL,6,'YAPE'),(250,'B001',187,NULL,NULL,35.40,'PEN','CONTADO',30.00,5.40,18.00,0.00,0.00,'2026-10-17 10:44:00',23,'BOLETA',NULL,6,'EFECTIVO'),(251,'B001',188,NULL,NULL,93.22,'PEN','CONTADO',79.00,14.22,18.00,0.00,0.00,'2026-10-07 13:22:00',23,'BOLETA',NULL,6,'EFECTIVO'),(252,'B001',189,NULL,NULL,96.76,'PEN','CONTADO',82.00,14.76,18.00,0.00,0.00,'2026-10-01 11:32:00',25,'BOLETA',NULL,6,'TARJETA'),(253,'F001',64,NULL,NULL,28.91,'PEN','CONTADO',24.50,4.41,18.00,0.00,0.00,'2026-09-09 17:49:00',23,'FACTURA',NULL,6,'EFECTIVO'),(254,'B001',190,NULL,NULL,97.94,'PEN','CONTADO',83.00,14.94,18.00,0.00,0.00,'2026-10-06 18:46:00',23,'BOLETA',NULL,6,'EFECTIVO'),(255,'B001',191,NULL,NULL,81.42,'PEN','CONTADO',69.00,12.42,18.00,0.00,0.00,'2026-09-18 19:14:00',24,'BOLETA',NULL,6,'EFECTIVO'),(256,'B001',192,NULL,NULL,44.25,'PEN','CONTADO',37.50,6.75,18.00,0.00,0.00,'2026-09-08 19:07:00',23,'BOLETA',NULL,6,'EFECTIVO'),(257,'F001',65,NULL,NULL,78.47,'PEN','CONTADO',66.50,11.97,18.00,0.00,0.00,'2026-10-12 17:51:00',23,'FACTURA',NULL,6,'YAPE'),(258,'B001',193,NULL,NULL,142.78,'PEN','CONTADO',121.00,21.78,18.00,0.00,0.00,'2026-09-17 18:27:00',23,'BOLETA',NULL,6,'EFECTIVO'),(259,'B001',194,NULL,NULL,38.35,'PEN','CONTADO',32.50,5.85,18.00,0.00,0.00,'2026-09-19 18:51:00',23,'BOLETA',NULL,6,'EFECTIVO'),(260,'B001',195,NULL,NULL,49.56,'PEN','CONTADO',42.00,7.56,18.00,0.00,0.00,'2026-10-22 17:18:00',24,'BOLETA',NULL,6,'EFECTIVO'),(261,'B001',196,NULL,NULL,69.62,'PEN','CONTADO',59.00,10.62,18.00,0.00,0.00,'2026-10-22 18:53:21',26,'BOLETA',1,6,'TARJETA'),(262,'B001',197,NULL,NULL,6.49,'PEN','CONTADO',5.50,0.99,18.00,0.00,0.00,'2026-10-22 19:03:49',1,'FACTURA',2,6,'TARJETA'),(263,'B001',198,NULL,NULL,6.49,'PEN','CONTADO',5.50,0.99,18.00,0.00,0.00,'2026-10-24 21:53:14',1,'BOLETA',3,6,'TARJETA'),(264,'B001',199,NULL,NULL,6.49,'PEN','CONTADO',5.50,0.99,18.00,0.00,0.00,'2026-10-24 21:57:11',1,'BOLETA',3,6,'TARJETA');
/*!40000 ALTER TABLE `venta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'db_ventas'
--

--
-- Dumping routines for database 'db_ventas'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-24 22:54:08
