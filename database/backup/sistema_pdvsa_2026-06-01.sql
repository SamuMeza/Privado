-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: sistema_pdvsa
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
-- Table structure for table `alertas`
--

DROP TABLE IF EXISTS `alertas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `alertas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_destino_id` int(11) NOT NULL,
  `tipo_alerta` varchar(50) NOT NULL,
  `mensaje` text NOT NULL,
  `entidad_relacionada_tipo` varchar(20) DEFAULT NULL,
  `entidad_relacionada_id` int(11) DEFAULT NULL,
  `fecha_generacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_vencimiento_referencia` date DEFAULT NULL,
  `leida` tinyint(1) DEFAULT 0,
  `fecha_lectura` timestamp NULL DEFAULT NULL,
  `accion_tomada` varchar(20) DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_alertas_usuario` (`usuario_destino_id`),
  KEY `idx_alertas_tipo` (`tipo_alerta`),
  KEY `idx_alertas_leida` (`leida`),
  KEY `idx_alertas_fecha` (`fecha_generacion`),
  CONSTRAINT `fk_alertas_usuario` FOREIGN KEY (`usuario_destino_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alertas`
--

LOCK TABLES `alertas` WRITE;
/*!40000 ALTER TABLE `alertas` DISABLE KEYS */;
/*!40000 ALTER TABLE `alertas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `areas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `localidad_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_areas_localidad_id` (`localidad_id`),
  KEY `idx_areas_nombre` (`nombre`),
  CONSTRAINT `fk_areas_localidad` FOREIGN KEY (`localidad_id`) REFERENCES `localidades` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
INSERT INTO `areas` VALUES (5,1,'Mantenimiento Mec??nico',NULL,'activo','2026-06-02 00:25:11','2026-06-02 00:25:11'),(6,1,'Mantenimiento El??ctrico',NULL,'activo','2026-06-02 00:25:11','2026-06-02 00:25:11'),(7,1,'Instrumentaci??n',NULL,'activo','2026-06-02 00:25:11','2026-06-02 00:25:11'),(8,1,'Operaciones',NULL,'activo','2026-06-02 00:25:11','2026-06-02 00:25:11'),(9,1,'Mantenimiento Mec??nico',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(10,1,'Mantenimiento El??ctrico',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(11,1,'Instrumentaci??n',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(12,1,'Operaciones',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(13,1,'Mantenimiento Mec??nico',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(14,1,'Mantenimiento El??ctrico',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(15,1,'Instrumentaci??n',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(16,1,'Operaciones',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(17,1,'Mantenimiento Mec??nico',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(18,1,'Mantenimiento El??ctrico',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(19,1,'Instrumentaci??n',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(20,1,'Operaciones',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(21,1,'Mantenimiento Mec??nico',NULL,'activo','2026-06-02 00:27:13','2026-06-02 00:27:13'),(22,1,'Mantenimiento El??ctrico',NULL,'activo','2026-06-02 00:27:13','2026-06-02 00:27:13'),(23,1,'Instrumentaci??n',NULL,'activo','2026-06-02 00:27:13','2026-06-02 00:27:13'),(24,1,'Operaciones',NULL,'activo','2026-06-02 00:27:13','2026-06-02 00:27:13');
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calibraciones`
--

DROP TABLE IF EXISTS `calibraciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `calibraciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `equipo_id` int(11) NOT NULL,
  `tipo_calibracion` varchar(50) NOT NULL,
  `fecha_ultima_calibracion` date NOT NULL,
  `fecha_proxima_calibracion` date NOT NULL,
  `entidad_certificadora` varchar(200) DEFAULT NULL,
  `certificado_ruta` varchar(255) DEFAULT NULL,
  `rango_medicion` varchar(100) DEFAULT NULL,
  `error_permitido` varchar(50) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `registrado_por_usuario_id` int(11) NOT NULL,
  `estado` varchar(50) DEFAULT 'al_dia',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_calibraciones_registrado_por` (`registrado_por_usuario_id`),
  KEY `idx_calibraciones_equipo` (`equipo_id`),
  KEY `idx_calibraciones_fecha_proxima` (`fecha_proxima_calibracion`),
  KEY `idx_calibraciones_estado` (`estado`),
  CONSTRAINT `fk_calibraciones_equipo` FOREIGN KEY (`equipo_id`) REFERENCES `equipos` (`id`),
  CONSTRAINT `fk_calibraciones_registrado_por` FOREIGN KEY (`registrado_por_usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calibraciones`
--

LOCK TABLES `calibraciones` WRITE;
/*!40000 ALTER TABLE `calibraciones` DISABLE KEYS */;
/*!40000 ALTER TABLE `calibraciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categorias_equipo`
--

DROP TABLE IF EXISTS `categorias_equipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categorias_equipo` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `color_calendario` varchar(7) DEFAULT '#7BA7D9',
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_categorias_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias_equipo`
--

LOCK TABLES `categorias_equipo` WRITE;
/*!40000 ALTER TABLE `categorias_equipo` DISABLE KEYS */;
INSERT INTO `categorias_equipo` VALUES (1,'Bomba Centrífuga','Equipos de bombeo centrífugo','#7BA7D9','activo','2026-06-01 14:42:02','2026-06-01 14:42:02'),(2,'Compresor','Compresores de aire y gas','#A8D5BA','activo','2026-06-01 14:42:02','2026-06-01 14:42:02'),(3,'Válvula','Válvulas de control y seguridad','#F4D03F','activo','2026-06-01 14:42:02','2026-06-01 14:42:02'),(4,'Motor Eléctrico','Motores eléctricos','#E8837B','activo','2026-06-01 14:42:02','2026-06-01 14:42:02'),(5,'Intercambiador de Calor','Intercambiadores de calor','#C39BD3','activo','2026-06-01 14:42:02','2026-06-01 14:42:02'),(6,'Tanque','Tanques de almacenamiento','#85C1E9','activo','2026-06-01 14:42:02','2026-06-01 14:42:02');
/*!40000 ALTER TABLE `categorias_equipo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checklist_items`
--

DROP TABLE IF EXISTS `checklist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `checklist_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `checklist_id` int(11) NOT NULL,
  `orden_ejecucion` int(11) NOT NULL,
  `descripcion_tarea` text NOT NULL,
  `es_obligatorio` tinyint(1) DEFAULT 1,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_checklist_items_checklist` (`checklist_id`),
  KEY `idx_checklist_items_orden` (`orden_ejecucion`),
  CONSTRAINT `fk_checklist_items_checklist` FOREIGN KEY (`checklist_id`) REFERENCES `checklists` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklist_items`
--

LOCK TABLES `checklist_items` WRITE;
/*!40000 ALTER TABLE `checklist_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `checklist_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `checklists`
--

DROP TABLE IF EXISTS `checklists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `checklists` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nivel_mantenimiento_id` int(11) NOT NULL,
  `nombre_checklist` varchar(200) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_checklists_nivel` (`nivel_mantenimiento_id`),
  CONSTRAINT `fk_checklists_nivel` FOREIGN KEY (`nivel_mantenimiento_id`) REFERENCES `niveles_mantenimiento` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `checklists`
--

LOCK TABLES `checklists` WRITE;
/*!40000 ALTER TABLE `checklists` DISABLE KEYS */;
/*!40000 ALTER TABLE `checklists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuracion_sistema`
--

DROP TABLE IF EXISTS `configuracion_sistema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `configuracion_sistema` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `clave` varchar(100) NOT NULL,
  `valor` text NOT NULL,
  `descripcion` text DEFAULT NULL,
  `modificable_por` varchar(50) DEFAULT 'admin',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `clave` (`clave`),
  KEY `idx_config_clave` (`clave`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuracion_sistema`
--

LOCK TABLES `configuracion_sistema` WRITE;
/*!40000 ALTER TABLE `configuracion_sistema` DISABLE KEYS */;
INSERT INTO `configuracion_sistema` VALUES (1,'ruta_logo_pdvsa','/public/assets/images/logo-pdvsa.png','Ruta del logo PDVSA mostrado en el layout','admin','2026-05-31 00:25:05','2026-06-01 14:42:01'),(2,'email_dominio_interno','pdvsa.com','Dominio utilizado para generar correos internos de usuario','admin','2026-05-31 00:25:05','2026-05-31 00:25:05'),(3,'sesion_minutos_admin','10','Duración de sesión en minutos para Admin','admin','2026-05-31 00:25:05','2026-05-31 00:25:05'),(4,'sesion_minutos_supervisor','20','Duración de sesión en minutos para Supervisor','admin','2026-05-31 00:25:05','2026-05-31 00:25:05'),(5,'sesion_minutos_otros','35','Duración de sesión en minutos para otros roles','admin','2026-05-31 00:25:05','2026-05-31 00:25:05'),(7,'colores_familia_calendario','{}','JSON con mapeo de familia -> color hex para el calendario de mantenimiento','admin','2026-11-27 19:07:17','2026-11-27 19:07:17');
/*!40000 ALTER TABLE `configuracion_sistema` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ejecucion_checklist_items`
--

DROP TABLE IF EXISTS `ejecucion_checklist_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ejecucion_checklist_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ejecucion_preventiva_id` int(11) DEFAULT NULL,
  `orden_correctiva_id` int(11) DEFAULT NULL,
  `checklist_item_id` int(11) NOT NULL,
  `marcado_como_hecho` tinyint(1) DEFAULT 0,
  `observacion_item` text DEFAULT NULL,
  `fecha_marcado` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ejecucion_items_ejecucion` (`ejecucion_preventiva_id`),
  KEY `idx_ejecucion_items_otc` (`orden_correctiva_id`),
  KEY `idx_ejecucion_items_checklist` (`checklist_item_id`),
  CONSTRAINT `fk_ejecucion_items_checklist` FOREIGN KEY (`checklist_item_id`) REFERENCES `checklist_items` (`id`),
  CONSTRAINT `fk_ejecucion_items_ejecucion` FOREIGN KEY (`ejecucion_preventiva_id`) REFERENCES `ejecuciones_preventivas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_ejecucion_items_orden_correctiva` FOREIGN KEY (`orden_correctiva_id`) REFERENCES `ordenes_correctivas` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ejecucion_checklist_items`
--

LOCK TABLES `ejecucion_checklist_items` WRITE;
/*!40000 ALTER TABLE `ejecucion_checklist_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `ejecucion_checklist_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ejecuciones_preventivas`
--

DROP TABLE IF EXISTS `ejecuciones_preventivas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ejecuciones_preventivas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `orden_preventiva_id` int(11) NOT NULL,
  `mantenedor_id` int(11) NOT NULL,
  `fecha_inicio_real` timestamp NULL DEFAULT NULL,
  `fecha_fin_real` timestamp NULL DEFAULT NULL,
  `observaciones_mantenedor` text DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_ejecuciones_otp` (`orden_preventiva_id`),
  KEY `idx_ejecuciones_mantenedor` (`mantenedor_id`),
  CONSTRAINT `fk_ejecuciones_mantenedor` FOREIGN KEY (`mantenedor_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_ejecuciones_orden_preventiva` FOREIGN KEY (`orden_preventiva_id`) REFERENCES `ordenes_preventivas` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ejecuciones_preventivas`
--

LOCK TABLES `ejecuciones_preventivas` WRITE;
/*!40000 ALTER TABLE `ejecuciones_preventivas` DISABLE KEYS */;
/*!40000 ALTER TABLE `ejecuciones_preventivas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipos`
--

DROP TABLE IF EXISTS `equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `equipos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_activo_fijo` varchar(100) NOT NULL,
  `serial` varchar(100) DEFAULT NULL,
  `nombre` varchar(200) NOT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `modelo` varchar(100) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `categoria_id` int(11) NOT NULL,
  `zona_id` int(11) NOT NULL,
  `grupo_responsable` varchar(100) DEFAULT NULL,
  `grupo_seguridad_id` int(11) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `foto_equipo` varchar(255) DEFAULT NULL,
  `fecha_registro` date DEFAULT current_timestamp(),
  `registrado_por_usuario_id` int(11) NOT NULL,
  `ultima_modificacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `modificado_por_usuario_id` int(11) DEFAULT NULL,
  `esta_bloqueado` tinyint(1) DEFAULT 0,
  `motivo_bloqueo` text DEFAULT NULL,
  `bloqueado_por_usuario_id` int(11) DEFAULT NULL,
  `fecha_bloqueo` timestamp NULL DEFAULT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_activo_fijo` (`numero_activo_fijo`),
  KEY `fk_equipos_grupo_seguridad` (`grupo_seguridad_id`),
  KEY `fk_equipos_registrado_por` (`registrado_por_usuario_id`),
  KEY `fk_equipos_modificado_por` (`modificado_por_usuario_id`),
  KEY `fk_equipos_bloqueado_por` (`bloqueado_por_usuario_id`),
  KEY `idx_equipos_numero_activo` (`numero_activo_fijo`),
  KEY `idx_equipos_nombre` (`nombre`),
  KEY `idx_equipos_categoria` (`categoria_id`),
  KEY `idx_equipos_zona` (`zona_id`),
  KEY `idx_equipos_estado` (`estado`),
  KEY `idx_equipos_bloqueado` (`esta_bloqueado`),
  CONSTRAINT `fk_equipos_bloqueado_por` FOREIGN KEY (`bloqueado_por_usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_equipos_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_equipo` (`id`),
  CONSTRAINT `fk_equipos_grupo_seguridad` FOREIGN KEY (`grupo_seguridad_id`) REFERENCES `grupos_seguridad` (`id`),
  CONSTRAINT `fk_equipos_modificado_por` FOREIGN KEY (`modificado_por_usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_equipos_registrado_por` FOREIGN KEY (`registrado_por_usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_equipos_zona` FOREIGN KEY (`zona_id`) REFERENCES `zonas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos`
--

LOCK TABLES `equipos` WRITE;
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` VALUES (16,'CMP-001',NULL,'Compresor Atlas 1',NULL,NULL,'Compresor de aire principal',2,6,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(17,'CMP-002',NULL,'Compresor Atlas 2',NULL,NULL,'Compresor de aire auxiliar',2,6,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(18,'CMP-003',NULL,'Compresor Sullair',NULL,NULL,'Compresor de respaldo',2,6,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(19,'BMB-001',NULL,'Bomba Centr??fuga 1',NULL,NULL,'Bomba de circulating water',1,7,'TU hermana',NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',1,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:33:47'),(20,'BMB-002',NULL,'Bomba Centr??fuga 2',NULL,NULL,'Bomba de process water',2,7,'TU hermana',NULL,'inactivo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',1,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-11 15:53:34'),(21,'BMB-003',NULL,'Bomba de Desazolve',NULL,NULL,'Bomba para lodos',1,7,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(22,'VLV-001',NULL,'V??lvula de Control V-101',NULL,NULL,'V??lvula de control de flujo',3,8,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(23,'VLV-002',NULL,'V??lvula de Seguridad V-201',NULL,NULL,'V??lvula de alivio de presi??n',3,8,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(24,'VLV-003',NULL,'V??lvula Mariposa V-301',NULL,NULL,'V??lvula de aislamiento',3,8,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(25,'MTR-001',NULL,'Motor El??ctrico 1',NULL,NULL,'Motor de 100 HP',4,9,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(26,'MTR-002',NULL,'Motor El??ctrico 2',NULL,NULL,'Motor de 50 HP',4,9,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(27,'MTR-003',NULL,'Motor de Ventilador',NULL,NULL,'Motor de ventilaci??n industrial',4,9,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(28,'TNQ-001',NULL,'Tanque de Almacenamiento 1',NULL,NULL,'Tanque de 5000 galones',6,10,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(29,'TNQ-002',NULL,'Tanque de Almacenamiento 2',NULL,NULL,'Tanque de 10000 galones',6,10,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14'),(30,'TNQ-003',NULL,'Tanque de Proceso',NULL,NULL,'Tanque de proceso qu??mico',6,10,NULL,NULL,'activo',NULL,'2026-06-01',1,'2026-06-02 00:27:14',NULL,0,NULL,NULL,NULL,'2026-06-02 00:27:14','2026-06-02 00:27:14');
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fotos_correctivas`
--

DROP TABLE IF EXISTS `fotos_correctivas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fotos_correctivas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `orden_correctiva_id` int(11) NOT NULL,
  `ruta_archivo` varchar(255) NOT NULL,
  `nombre_original` varchar(255) NOT NULL,
  `tamano_kb` int(11) NOT NULL,
  `tipo` varchar(20) DEFAULT 'durante',
  `subida_por_usuario_id` int(11) NOT NULL,
  `fecha_subida` timestamp NOT NULL DEFAULT current_timestamp(),
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_fotos_subida_por` (`subida_por_usuario_id`),
  KEY `idx_fotos_otc` (`orden_correctiva_id`),
  KEY `idx_fotos_tipo` (`tipo`),
  CONSTRAINT `fk_fotos_otc` FOREIGN KEY (`orden_correctiva_id`) REFERENCES `ordenes_correctivas` (`id`),
  CONSTRAINT `fk_fotos_subida_por` FOREIGN KEY (`subida_por_usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fotos_correctivas`
--

LOCK TABLES `fotos_correctivas` WRITE;
/*!40000 ALTER TABLE `fotos_correctivas` DISABLE KEYS */;
/*!40000 ALTER TABLE `fotos_correctivas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grupos_seguridad`
--

DROP TABLE IF EXISTS `grupos_seguridad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `grupos_seguridad` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_grupos_nombre` (`nombre`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grupos_seguridad`
--

LOCK TABLES `grupos_seguridad` WRITE;
/*!40000 ALTER TABLE `grupos_seguridad` DISABLE KEYS */;
/*!40000 ALTER TABLE `grupos_seguridad` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instalaciones`
--

DROP TABLE IF EXISTS `instalaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `instalaciones` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `area_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `codigo_instalacion` varchar(50) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_instalaciones_area_id` (`area_id`),
  KEY `idx_instalaciones_codigo` (`codigo_instalacion`),
  CONSTRAINT `fk_instalaciones_area` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instalaciones`
--

LOCK TABLES `instalaciones` WRITE;
/*!40000 ALTER TABLE `instalaciones` DISABLE KEYS */;
INSERT INTO `instalaciones` VALUES (5,5,'Planta Compresores',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(6,5,'Estaci??n de Bombeo',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(7,5,'Torres de Enfriamiento',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(8,6,'Subestaci??n El??ctrica',NULL,'activo','2026-06-02 00:25:48','2026-06-02 00:25:48'),(9,5,'Planta Compresores',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(10,5,'Estaci??n de Bombeo',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(11,5,'Torres de Enfriamiento',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(12,6,'Subestaci??n El??ctrica',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(13,5,'Planta Compresores',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(14,5,'Estaci??n de Bombeo',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(15,5,'Torres de Enfriamiento',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(16,6,'Subestaci??n El??ctrica',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(17,5,'Planta Compresores',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(18,5,'Estaci??n de Bombeo',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(19,5,'Torres de Enfriamiento',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(20,6,'Subestaci??n El??ctrica',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14');
/*!40000 ALTER TABLE `instalaciones` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `localidades`
--

DROP TABLE IF EXISTS `localidades`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `localidades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_localidades_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `localidades`
--

LOCK TABLES `localidades` WRITE;
/*!40000 ALTER TABLE `localidades` DISABLE KEYS */;
INSERT INTO `localidades` VALUES (1,'Punta de Mata','activo','2026-06-01 14:42:01','2026-06-01 14:42:01');
/*!40000 ALTER TABLE `localidades` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `logs_auditoria`
--

DROP TABLE IF EXISTS `logs_auditoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `logs_auditoria` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) DEFAULT NULL,
  `accion` varchar(20) NOT NULL,
  `tabla_afectada` varchar(50) NOT NULL,
  `registro_afectado_id` int(11) DEFAULT NULL,
  `datos_anteriores_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_anteriores_json`)),
  `datos_nuevos_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`datos_nuevos_json`)),
  `direccion_ip` varchar(45) DEFAULT NULL,
  `fecha_hora` timestamp NOT NULL DEFAULT current_timestamp(),
  `descripcion` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_logs_usuario` (`usuario_id`),
  KEY `idx_logs_accion` (`accion`),
  KEY `idx_logs_tabla` (`tabla_afectada`),
  KEY `idx_logs_fecha` (`fecha_hora`),
  KEY `idx_logs_registro` (`tabla_afectada`,`registro_afectado_id`),
  CONSTRAINT `fk_logs_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `logs_auditoria`
--

LOCK TABLES `logs_auditoria` WRITE;
/*!40000 ALTER TABLE `logs_auditoria` DISABLE KEYS */;
INSERT INTO `logs_auditoria` VALUES (1,1,'eliminar','ordenes_correctivas',6,NULL,NULL,'::1','2026-06-02 00:37:50','Orden eliminada: OCR-2026-006');
/*!40000 ALTER TABLE `logs_auditoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `niveles_mantenimiento`
--

DROP TABLE IF EXISTS `niveles_mantenimiento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `niveles_mantenimiento` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `categoria_id` int(11) NOT NULL,
  `nombre_nivel` varchar(50) NOT NULL,
  `frecuencia` varchar(50) NOT NULL,
  `duracion_estimada_horas` decimal(4,2) NOT NULL,
  `cantidad_ejecutores_requeridos` int(11) DEFAULT 1,
  `descripcion` text DEFAULT NULL,
  `es_automatico` tinyint(1) DEFAULT 1,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_niveles_categoria` (`categoria_id`),
  KEY `idx_niveles_frecuencia` (`frecuencia`),
  CONSTRAINT `fk_niveles_categoria` FOREIGN KEY (`categoria_id`) REFERENCES `categorias_equipo` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `niveles_mantenimiento`
--

LOCK TABLES `niveles_mantenimiento` WRITE;
/*!40000 ALTER TABLE `niveles_mantenimiento` DISABLE KEYS */;
INSERT INTO `niveles_mantenimiento` VALUES (1,1,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(2,2,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(3,5,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(4,4,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(5,6,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(6,3,'Mantenimiento Mensual','mensual',4.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(8,1,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(9,2,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(10,5,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(11,4,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(12,6,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(13,3,'Mantenimiento Trimestral','trimestral',8.00,2,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(15,1,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(16,2,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(17,5,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(18,4,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(19,6,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57'),(20,3,'Mantenimiento Semestral','semestral',16.00,3,NULL,1,'activo','2026-06-02 00:28:57','2026-06-02 00:28:57');
/*!40000 ALTER TABLE `niveles_mantenimiento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordenes_correctivas`
--

DROP TABLE IF EXISTS `ordenes_correctivas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ordenes_correctivas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_unico` varchar(50) NOT NULL,
  `equipo_id` int(11) NOT NULL,
  `tipo_falla_id` int(11) NOT NULL,
  `prioridad_id` int(11) NOT NULL,
  `zona_id` int(11) DEFAULT NULL,
  `fecha_reporte` date NOT NULL,
  `hora_reporte` time NOT NULL,
  `reportado_por_usuario_id` int(11) NOT NULL,
  `fecha_inicio_reparacion` date DEFAULT NULL,
  `hora_inicio_reparacion` time DEFAULT NULL,
  `fecha_fin_reparacion` date DEFAULT NULL,
  `hora_fin_reparacion` time DEFAULT NULL,
  `descripcion_falla` text NOT NULL,
  `acciones_tomadas` text DEFAULT NULL,
  `causa_raiz` text DEFAULT NULL,
  `repuestos_utilizados` text DEFAULT NULL,
  `downtime_calculado_minutos` int(11) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'reportada',
  `supervisor_asigno_id` int(11) DEFAULT NULL,
  `mantenedor_id` int(11) DEFAULT NULL,
  `cerrada_por_usuario_id` int(11) DEFAULT NULL,
  `fecha_cierre` timestamp NULL DEFAULT NULL,
  `es_preventivo_fuera_de_plan` tinyint(1) DEFAULT 0,
  `es_reporte_condicion` tinyint(1) DEFAULT 0,
  `condicion_observada` text DEFAULT NULL,
  `recomendacion_condicion` text DEFAULT NULL,
  `orden_preventiva_relacionada_id` int(11) DEFAULT NULL,
  `orden_correctiva_relacionada_id` int(11) DEFAULT NULL,
  `creada_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo_unico` (`codigo_unico`),
  KEY `fk_otc_tipo_falla` (`tipo_falla_id`),
  KEY `fk_otc_prioridad` (`prioridad_id`),
  KEY `fk_otc_reportado_por` (`reportado_por_usuario_id`),
  KEY `fk_otc_supervisor` (`supervisor_asigno_id`),
  KEY `fk_otc_cerrada_por` (`cerrada_por_usuario_id`),
  KEY `fk_otc_orden_preventiva_relacionada` (`orden_preventiva_relacionada_id`),
  KEY `fk_otc_orden_correctiva_relacionada` (`orden_correctiva_relacionada_id`),
  KEY `idx_otc_codigo` (`codigo_unico`),
  KEY `idx_otc_equipo` (`equipo_id`),
  KEY `idx_otc_estado` (`estado`),
  KEY `idx_otc_fecha_reporte` (`fecha_reporte`),
  KEY `idx_otc_mantenedor` (`mantenedor_id`),
  KEY `idx_otc_es_condicion` (`es_reporte_condicion`),
  KEY `idx_otc_zona` (`zona_id`),
  CONSTRAINT `fk_otc_cerrada_por` FOREIGN KEY (`cerrada_por_usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_otc_equipo` FOREIGN KEY (`equipo_id`) REFERENCES `equipos` (`id`),
  CONSTRAINT `fk_otc_mantenedor` FOREIGN KEY (`mantenedor_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_otc_orden_correctiva_relacionada` FOREIGN KEY (`orden_correctiva_relacionada_id`) REFERENCES `ordenes_correctivas` (`id`),
  CONSTRAINT `fk_otc_orden_preventiva_relacionada` FOREIGN KEY (`orden_preventiva_relacionada_id`) REFERENCES `ordenes_preventivas` (`id`),
  CONSTRAINT `fk_otc_prioridad` FOREIGN KEY (`prioridad_id`) REFERENCES `prioridades_falla` (`id`),
  CONSTRAINT `fk_otc_reportado_por` FOREIGN KEY (`reportado_por_usuario_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_otc_supervisor` FOREIGN KEY (`supervisor_asigno_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_otc_tipo_falla` FOREIGN KEY (`tipo_falla_id`) REFERENCES `tipos_falla` (`id`),
  CONSTRAINT `fk_otc_zona` FOREIGN KEY (`zona_id`) REFERENCES `zonas` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordenes_correctivas`
--

LOCK TABLES `ordenes_correctivas` WRITE;
/*!40000 ALTER TABLE `ordenes_correctivas` DISABLE KEYS */;
INSERT INTO `ordenes_correctivas` VALUES (1,'OCR-2026-001',16,1,1,6,'2026-01-10','14:30:00',1,NULL,NULL,NULL,NULL,'Ruido anormal en compresor','Se reemplazaron rodamientos',NULL,NULL,NULL,'cerrada',NULL,1,NULL,'2026-01-13 04:00:00',0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(3,'OCR-2026-003',22,3,1,8,'2026-02-08','11:00:00',1,NULL,NULL,NULL,NULL,'V??lvula no cierra completamente','Se ajust?? el actuador',NULL,NULL,NULL,'cerrada',NULL,1,NULL,'2026-02-11 04:00:00',0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(7,'OCR-2026-007',26,1,2,9,'2026-03-20','14:00:00',1,NULL,NULL,NULL,NULL,'Motor hace ruido anormal','Se lubricaron rodamientos',NULL,NULL,NULL,'cerrada',NULL,1,NULL,'2026-03-23 04:00:00',0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(8,'OCR-2026-008',18,1,1,6,'2026-04-15','10:00:00',1,NULL,NULL,NULL,NULL,'Compresor perdiendo presi??n','Pendiente de revisi??n',NULL,NULL,NULL,'reportada',NULL,1,NULL,NULL,0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(9,'OCR-2026-009',23,3,2,8,'2026-04-18','15:30:00',1,NULL,NULL,NULL,NULL,'V??lvula de seguridad gotea','Programar mantenimiento',NULL,NULL,NULL,'reportada',NULL,1,NULL,NULL,0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(10,'OCR-2026-010',28,5,1,10,'2026-04-20','09:00:00',1,NULL,NULL,NULL,NULL,'Fuga en tanque de proceso','Evacuar zona y reparar',NULL,NULL,NULL,'reportada',NULL,1,NULL,NULL,0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(11,'OCR-2026-011',21,2,2,7,'2026-04-22','11:15:00',1,NULL,NULL,NULL,NULL,'Bomba no entrega caudal','Desmontar e inspeccionar impeler',NULL,NULL,NULL,'en_progreso',NULL,1,NULL,NULL,0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(12,'OCR-2026-012',29,4,3,10,'2026-04-25','08:30:00',1,NULL,NULL,NULL,NULL,'Tanque presenta corrosi??n','Preparar revestimiento',NULL,NULL,NULL,'en_progreso',NULL,1,NULL,NULL,0,0,NULL,NULL,NULL,NULL,'2026-06-02 00:30:12','2026-06-02 00:30:12');
/*!40000 ALTER TABLE `ordenes_correctivas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ordenes_preventivas`
--

DROP TABLE IF EXISTS `ordenes_preventivas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ordenes_preventivas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `codigo_unico` varchar(50) NOT NULL,
  `equipo_id` int(11) NOT NULL,
  `nivel_mantenimiento_id` int(11) NOT NULL,
  `fecha_planificada` date NOT NULL,
  `hora_inicio` time DEFAULT NULL,
  `hora_fin` time DEFAULT NULL,
  `fecha_asignacion` date DEFAULT NULL,
  `fecha_inicio_ejecucion` timestamp NULL DEFAULT NULL,
  `fecha_cierre_ejecucion` timestamp NULL DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'planificada',
  `planificador_id` int(11) NOT NULL,
  `supervisor_asigno_id` int(11) DEFAULT NULL,
  `mantenedor_id` int(11) DEFAULT NULL,
  `duracion_estimada_horas` decimal(4,2) NOT NULL,
  `duracion_real_horas` decimal(4,2) DEFAULT NULL,
  `observaciones_mantenedor` text DEFAULT NULL,
  `observaciones_supervisor` text DEFAULT NULL,
  `motivo_suspension` text DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `codigo_otp_validacion` varchar(6) DEFAULT NULL,
  `generada_automaticamente` tinyint(1) DEFAULT 1,
  `creada_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizada_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo_unico` (`codigo_unico`),
  KEY `fk_ordenes_preventivas_nivel` (`nivel_mantenimiento_id`),
  KEY `fk_ordenes_preventivas_planificador` (`planificador_id`),
  KEY `fk_ordenes_preventivas_supervisor` (`supervisor_asigno_id`),
  KEY `idx_otp_codigo` (`codigo_unico`),
  KEY `idx_otp_equipo` (`equipo_id`),
  KEY `idx_otp_estado` (`estado`),
  KEY `idx_otp_fecha_planificada` (`fecha_planificada`),
  KEY `idx_otp_mantenedor` (`mantenedor_id`),
  CONSTRAINT `fk_ordenes_preventivas_equipo` FOREIGN KEY (`equipo_id`) REFERENCES `equipos` (`id`),
  CONSTRAINT `fk_ordenes_preventivas_mantenedor` FOREIGN KEY (`mantenedor_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_ordenes_preventivas_nivel` FOREIGN KEY (`nivel_mantenimiento_id`) REFERENCES `niveles_mantenimiento` (`id`),
  CONSTRAINT `fk_ordenes_preventivas_planificador` FOREIGN KEY (`planificador_id`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_ordenes_preventivas_supervisor` FOREIGN KEY (`supervisor_asigno_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ordenes_preventivas`
--

LOCK TABLES `ordenes_preventivas` WRITE;
/*!40000 ALTER TABLE `ordenes_preventivas` DISABLE KEYS */;
INSERT INTO `ordenes_preventivas` VALUES (31,'OPR-2026-001',16,1,'2026-01-15','08:00:00','10:00:00',NULL,NULL,'2026-01-16 04:00:00','cerrada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento preventivo compresor Atlas 1',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(32,'OPR-2026-002',19,1,'2026-01-20','08:00:00','12:00:00',NULL,NULL,'2026-01-21 04:00:00','cerrada',1,NULL,NULL,4.00,NULL,NULL,NULL,NULL,'Mantenimiento bomba centr??fuga 1',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(33,'OPR-2026-003',22,2,'2026-02-05','09:00:00','11:00:00',NULL,NULL,'2026-02-06 04:00:00','cerrada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Calibraci??n v??lvula de control',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(34,'OPR-2026-004',25,1,'2026-02-10','08:00:00','09:30:00',NULL,NULL,'2026-02-11 04:00:00','cerrada',1,NULL,NULL,1.50,NULL,NULL,NULL,NULL,'Mantenimiento motor el??ctrico 1',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(35,'OPR-2026-005',28,2,'2026-02-15','10:00:00','14:00:00',NULL,NULL,'2026-02-16 04:00:00','cerrada',1,NULL,NULL,4.00,NULL,NULL,NULL,NULL,'Inspecci??n tanque de almacenamiento',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(36,'OPR-2026-006',17,1,'2026-03-01','08:00:00','10:00:00',NULL,NULL,'2026-03-02 04:00:00','cerrada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento preventivo compresor Atlas 2',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(37,'OPR-2026-007',20,1,'2026-03-10','08:00:00','12:00:00',NULL,NULL,'2026-03-11 04:00:00','cerrada',1,NULL,NULL,4.00,NULL,NULL,NULL,NULL,'Mantenimiento bomba centr??fuga 2',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(38,'OPR-2026-008',23,2,'2026-03-15','09:00:00','11:00:00',NULL,NULL,'2026-03-16 04:00:00','cerrada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento v??lvula de seguridad',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(39,'OPR-2026-009',18,1,'2026-04-01','08:00:00','12:00:00',NULL,NULL,NULL,'en_curso',1,NULL,NULL,4.00,NULL,NULL,NULL,NULL,'Mantenimiento compresor Sullair',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(40,'OPR-2026-010',21,1,'2026-04-05','08:00:00','10:00:00',NULL,NULL,NULL,'en_curso',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento bomba de desazolve',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(41,'OPR-2026-011',26,1,'2026-05-01','08:00:00','10:00:00',NULL,NULL,NULL,'planificada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento motor el??ctrico 2',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(42,'OPR-2026-012',29,2,'2026-05-10','09:00:00','13:00:00',NULL,NULL,NULL,'planificada',1,NULL,NULL,4.00,NULL,NULL,NULL,NULL,'Mantenimiento tanque de almacenamiento 2',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(43,'OPR-2026-013',24,1,'2026-05-15','08:00:00','10:00:00',NULL,NULL,NULL,'planificada',1,NULL,NULL,2.00,NULL,NULL,NULL,NULL,'Mantenimiento v??lvula mariposa',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(44,'OPR-2026-014',27,1,'2026-05-20','08:00:00','09:00:00',NULL,NULL,NULL,'planificada',1,NULL,NULL,1.00,NULL,NULL,NULL,NULL,'Mantenimiento motor ventilador',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(45,'OPR-2026-015',30,2,'2026-04-20','10:00:00','15:00:00',NULL,NULL,NULL,'suspendida',1,NULL,NULL,5.00,NULL,NULL,NULL,NULL,'Mantenimiento tanque de proceso - suspendido por falta de repuestos',NULL,1,'2026-06-02 00:30:12','2026-06-02 00:30:12'),(46,'PREV-20260611-F445E7',28,5,'2026-06-11',NULL,NULL,NULL,NULL,NULL,'planificada',1,NULL,NULL,1.00,NULL,NULL,NULL,NULL,NULL,NULL,1,'2026-06-11 15:54:28','2026-06-11 15:54:28');
/*!40000 ALTER TABLE `ordenes_preventivas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prioridades_falla`
--

DROP TABLE IF EXISTS `prioridades_falla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `prioridades_falla` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `color_alert` varchar(7) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_prioridades_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prioridades_falla`
--

LOCK TABLES `prioridades_falla` WRITE;
/*!40000 ALTER TABLE `prioridades_falla` DISABLE KEYS */;
INSERT INTO `prioridades_falla` VALUES (1,'Crítica','#FF0000','Falla que requiere atención inmediata, riesgo de seguridad o parada mayor','activo','2026-06-01 14:42:02'),(2,'Alta','#FF6600','Falla que debe atenderse en el menor tiempo posible','activo','2026-06-01 14:42:02'),(3,'Media','#FFCC00','Falla que puede esperar hasta 48 horas','activo','2026-06-01 14:42:02'),(4,'Baja','#00AA00','Falla que puede programarse en mantenimiento rutinario','activo','2026-06-01 14:42:02');
/*!40000 ALTER TABLE `prioridades_falla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reportes_generados`
--

DROP TABLE IF EXISTS `reportes_generados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reportes_generados` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_reporte` varchar(50) NOT NULL,
  `formato` varchar(10) DEFAULT 'pdf',
  `generado_por_usuario_id` int(11) NOT NULL,
  `fecha_generacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `parametros_filtros_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`parametros_filtros_json`)),
  `ruta_archivo` varchar(255) NOT NULL,
  `nombre_archivo_descarga` varchar(255) NOT NULL,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` varchar(20) DEFAULT 'completado',
  `tamano_bytes` int(11) DEFAULT NULL,
  `duracion_ms` int(11) DEFAULT NULL,
  `mensaje_error` text DEFAULT NULL,
  `ruta_archivo_csv` varchar(500) DEFAULT NULL,
  `nombre_archivo_csv` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_reportes_usuario` (`generado_por_usuario_id`),
  KEY `idx_reportes_tipo` (`tipo_reporte`),
  KEY `idx_reportes_fecha` (`fecha_generacion`),
  CONSTRAINT `fk_reportes_usuario` FOREIGN KEY (`generado_por_usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reportes_generados`
--

LOCK TABLES `reportes_generados` WRITE;
/*!40000 ALTER TABLE `reportes_generados` DISABLE KEYS */;
INSERT INTO `reportes_generados` VALUES (1,'resumen-mensual','pdf',1,'2026-06-02 00:43:19','{\"mes_desde\":\"2026-05\",\"mes_hasta\":\"2026-07\"}','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/resumen_mensual_2026-06-01_20-43-19.pdf','resumen_mensual_2026-06-01_20-43-19.pdf','2026-06-02 00:43:19','completado',162277,188,NULL,NULL,NULL),(2,'tecnicos','pdf',1,'2026-06-02 00:45:21','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/tecnicos_2026-06-01_20-45-21.pdf','tecnicos_2026-06-01_20-45-21.pdf','2026-06-02 00:45:21','completado',162180,184,NULL,NULL,NULL),(3,'resumen-mensual','pdf',1,'2026-06-02 01:00:36','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/resumen_mensual_2026-06-01_21-00-36.pdf','resumen_mensual_2026-06-01_21-00-36.pdf','2026-06-02 01:00:36','completado',162606,176,NULL,'C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/resumen_mensual_2026-06-01_21-00-36.csv','resumen_mensual_2026-06-01_21-00-36.csv'),(4,'tecnicos','pdf',1,'2026-06-02 01:00:51','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/tecnicos_2026-06-01_21-00-51.pdf','tecnicos_2026-06-01_21-00-51.pdf','2026-06-02 01:00:51','completado',162183,187,NULL,'C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/tecnicos_2026-06-01_21-00-51.csv','tecnicos_2026-06-01_21-00-51.csv'),(5,'resumen-mensual','pdf',1,'2026-06-02 01:07:53','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/resumen_mensual_2026-06-01_21-07-53.pdf','resumen_mensual_2026-06-01_21-07-53.pdf','2026-06-02 01:07:53','completado',162604,195,NULL,'C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/resumen_mensual_2026-06-01_21-07-54.csv','resumen_mensual_2026-06-01_21-07-54.csv'),(6,'fallas','pdf',1,'2026-06-02 01:09:58','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/fallas_2026-06-01_21-09-58.pdf','fallas_2026-06-01_21-09-58.pdf','2026-06-02 01:09:58','completado',163411,199,NULL,'C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/fallas_2026-06-01_21-09-58.csv','fallas_2026-06-01_21-09-58.csv'),(7,'cumplimiento','pdf',1,'2026-06-02 01:10:15','[]','C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/cumplimiento_2026-06-01_21-10-15.pdf','cumplimiento_2026-06-01_21-10-15.pdf','2026-06-02 01:10:15','completado',163900,183,NULL,'C:\\xampp\\htdocs\\sistema_pdvsa/storage/reportes-pdf/2026/06/cumplimiento_2026-06-01_21-10-15.csv','cumplimiento_2026-06-01_21-10-15.csv');
/*!40000 ALTER TABLE `reportes_generados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `permisos_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT json_object() CHECK (json_valid(`permisos_json`)),
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_roles_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Administrador','{}','Gestión total del sistema','activo','2026-05-30 15:24:12','2026-05-30 15:24:12'),(2,'Planificador/Programador','{}','Configura frecuencias, genera calendario','activo','2026-05-30 15:24:12','2026-05-30 15:24:12'),(3,'Supervisor','{}','Asigna, audita, desbloquea, ve reportes','activo','2026-05-30 15:24:12','2026-05-30 15:24:12'),(4,'Mantenedor','{}','Ejecuta, cierra, reporta fallas','activo','2026-05-30 15:24:12','2026-05-30 15:24:12');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_falla`
--

DROP TABLE IF EXISTS `tipos_falla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tipos_falla` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`),
  KEY `idx_tipos_falla_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_falla`
--

LOCK TABLES `tipos_falla` WRITE;
/*!40000 ALTER TABLE `tipos_falla` DISABLE KEYS */;
INSERT INTO `tipos_falla` VALUES (1,'Mecánica','Fallas de origen mecánico','activo','2026-06-01 14:42:02'),(2,'Eléctrica','Fallas de origen eléctrico','activo','2026-06-01 14:42:02'),(3,'Instrumentación','Fallas en instrumentos y sensores','activo','2026-06-01 14:42:02'),(4,'Fuga','Fugas de fluido o gas','activo','2026-06-01 14:42:02'),(5,'Vibración','Vibración anormal','activo','2026-06-01 14:42:02'),(6,'Ruido','Ruido anormal','activo','2026-06-01 14:42:02'),(7,'Desgaste','Desgaste por uso normal','activo','2026-06-01 14:42:02'),(8,'Corrosión','Corrosión o deterioro','activo','2026-06-01 14:42:02');
/*!40000 ALTER TABLE `tipos_falla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario_otp`
--

DROP TABLE IF EXISTS `usuario_otp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuario_otp` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` int(11) NOT NULL,
  `codigo` varchar(6) NOT NULL,
  `expiracion_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `generados_hoy` int(11) DEFAULT 0,
  `fecha_ultimo_generado` date DEFAULT NULL,
  `intentos_fallidos` int(11) DEFAULT 0,
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `fk_usuario_otp_usuario` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario_otp`
--

LOCK TABLES `usuario_otp` WRITE;
/*!40000 ALTER TABLE `usuario_otp` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuario_otp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `rol_id` int(11) NOT NULL,
  `nombre_completo` varchar(200) NOT NULL,
  `cargo` varchar(100) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `telefono_extension` varchar(50) DEFAULT NULL,
  `nombre_usuario` varchar(50) NOT NULL,
  `contrasena_hash` varchar(255) NOT NULL,
  `foto_perfil` varchar(255) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `ultimo_acceso` timestamp NULL DEFAULT NULL,
  `creado_por` int(11) DEFAULT NULL,
  `fecha_creacion` timestamp NOT NULL DEFAULT current_timestamp(),
  `sesion_activa_token` varchar(255) DEFAULT NULL,
  `sesion_expira_en` timestamp NULL DEFAULT NULL,
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  KEY `fk_usuarios_creado_por` (`creado_por`),
  KEY `idx_usuarios_nombre_usuario` (`nombre_usuario`),
  KEY `idx_usuarios_rol` (`rol_id`),
  KEY `idx_usuarios_estado` (`estado`),
  KEY `idx_usuarios_sesion_token` (`sesion_activa_token`),
  CONSTRAINT `fk_usuarios_creado_por` FOREIGN KEY (`creado_por`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `fk_usuarios_rol` FOREIGN KEY (`rol_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,1,'Administrador del Sistema','Administrador','admin@sistema.local',NULL,'admin','$2y$10$UBjLoQSH2RNAbXTQrDXohuIRB2u7RMqtSf./nKz4YbYDDcd5gERTy',NULL,'activo','2026-11-27 16:40:10',NULL,'2026-05-30 15:24:12','8bfee6f095e8f7b9f7340fa2155969ba63086ffdc6056ff31e3d60d1759987db','2026-11-27 16:50:10','2026-11-27 16:40:10'),(2,4,'Hernest','informatica','hernest@pdvsa.com','+584249281112','hernest','$2y$10$eapAvxqi5KMV4JbXVHduhOHosDQlHmpl4oNB7mp/DVapgJKYIUIrS',NULL,'activo',NULL,1,'2026-05-31 00:34:23',NULL,NULL,'2026-06-11 15:57:02'),(3,4,'Armando','crear planes de los trabajadores','armand@pdvsa.com','+58123456789','Armand','$2y$10$LBnzbVcFujmfWLnt6BTzG.95zgFmM4LfhQJ.Cr8mc9RoSVfqLCcC2',NULL,'activo',NULL,1,'2026-06-01 15:17:22',NULL,NULL,'2026-06-01 21:32:04');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zonas`
--

DROP TABLE IF EXISTS `zonas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `zonas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `instalacion_id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `codigo_zona` varchar(50) DEFAULT NULL,
  `estado` varchar(50) DEFAULT 'activo',
  `creado_en` timestamp NOT NULL DEFAULT current_timestamp(),
  `actualizado_en` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_zonas_instalacion_id` (`instalacion_id`),
  KEY `idx_zonas_codigo` (`codigo_zona`),
  CONSTRAINT `fk_zonas_instalacion` FOREIGN KEY (`instalacion_id`) REFERENCES `instalaciones` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zonas`
--

LOCK TABLES `zonas` WRITE;
/*!40000 ALTER TABLE `zonas` DISABLE KEYS */;
INSERT INTO `zonas` VALUES (6,5,'Zona A - Compresores',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(7,6,'Zona B - Bombas',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(8,7,'Zona C - V??lvulas',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(9,8,'Zona D - Motores',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(10,5,'Zona E - Tanques',NULL,'activo','2026-06-02 00:26:10','2026-06-02 00:26:10'),(11,5,'Zona A - Compresores',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(12,6,'Zona B - Bombas',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(13,7,'Zona C - V??lvulas',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(14,8,'Zona D - Motores',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(15,5,'Zona E - Tanques',NULL,'activo','2026-06-02 00:26:43','2026-06-02 00:26:43'),(16,5,'Zona A - Compresores',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(17,6,'Zona B - Bombas',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(18,7,'Zona C - V??lvulas',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(19,8,'Zona D - Motores',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14'),(20,5,'Zona E - Tanques',NULL,'activo','2026-06-02 00:27:14','2026-06-02 00:27:14');
/*!40000 ALTER TABLE `zonas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'sistema_pdvsa'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_calcular_downtime` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_calcular_downtime`(IN p_orden_correctiva_id INT)
BEGIN
    DECLARE v_fecha_inicio DATE;
    DECLARE v_hora_inicio TIME;
    DECLARE v_fecha_fin DATE;
    DECLARE v_hora_fin TIME;
    DECLARE v_downtime INT;

    SELECT fecha_reporte, hora_reporte, fecha_fin_reparacion, hora_fin_reparacion
    INTO v_fecha_inicio, v_hora_inicio, v_fecha_fin, v_hora_fin
    FROM ordenes_correctivas
    WHERE id = p_orden_correctiva_id;

    IF v_fecha_fin IS NOT NULL AND v_hora_fin IS NOT NULL THEN
        SET v_downtime = TIMESTAMPDIFF(MINUTE,
            CONCAT(v_fecha_inicio, ' ', v_hora_inicio),
            CONCAT(v_fecha_fin, ' ', v_hora_fin)
        );
        IF v_downtime < 0 THEN SET v_downtime = 0; END IF;

        UPDATE ordenes_correctivas
        SET downtime_calculado_minutos = v_downtime
        WHERE id = p_orden_correctiva_id;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_generar_alertas` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_generar_alertas`()
BEGIN
    -- Alertas de calibraciones vencidas
    INSERT INTO alertas (usuario_destino_id, tipo_alerta, mensaje, entidad_relacionada_tipo, entidad_relacionada_id, fecha_vencimiento_referencia)
    SELECT c.registrado_por_usuario_id, 'calibracion_vencida',
           CONCAT('Calibración vencida para equipo #', c.equipo_id),
           'calibracion', c.id, c.fecha_proxima_calibracion
    FROM calibraciones c
    WHERE c.fecha_proxima_calibracion < CURDATE() AND c.estado = 'al_dia'
      AND NOT EXISTS (
          SELECT 1 FROM alertas a
          WHERE a.entidad_relacionada_tipo = 'calibracion'
            AND a.entidad_relacionada_id = c.id
            AND a.tipo_alerta = 'calibracion_vencida'
      );

    -- Alertas de calibraciones próximas (30 días)
    INSERT INTO alertas (usuario_destino_id, tipo_alerta, mensaje, entidad_relacionada_tipo, entidad_relacionada_id, fecha_vencimiento_referencia)
    SELECT c.registrado_por_usuario_id, 'calibracion_proxima',
           CONCAT('Calibración próxima a vencer para equipo #', c.equipo_id),
           'calibracion', c.id, c.fecha_proxima_calibracion
    FROM calibraciones c
    WHERE c.fecha_proxima_calibracion BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
      AND c.estado = 'al_dia'
      AND NOT EXISTS (
          SELECT 1 FROM alertas a
          WHERE a.entidad_relacionada_tipo = 'calibracion'
            AND a.entidad_relacionada_id = c.id
            AND a.tipo_alerta = 'calibracion_proxima'
      );

    -- Alertas de órdenes preventivas vencidas
    INSERT INTO alertas (usuario_destino_id, tipo_alerta, mensaje, entidad_relacionada_tipo, entidad_relacionada_id, fecha_vencimiento_referencia)
    SELECT op.mantenedor_id, 'preventiva_vencida',
           CONCAT('Orden preventiva ', op.codigo_unico, ' está vencida'),
           'orden_preventiva', op.id, op.fecha_planificada
    FROM ordenes_preventivas op
    WHERE op.fecha_planificada < CURDATE() AND op.estado IN ('planificada', 'asignada')
      AND op.mantenedor_id IS NOT NULL
      AND NOT EXISTS (
          SELECT 1 FROM alertas a
          WHERE a.entidad_relacionada_tipo = 'orden_preventiva'
            AND a.entidad_relacionada_id = op.id
            AND a.tipo_alerta = 'preventiva_vencida'
      );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_generar_calendario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_generar_calendario`(IN p_year INT)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_nivel_id INT;
    DECLARE v_categoria_id INT;
    DECLARE v_frecuencia VARCHAR(50);
    DECLARE v_nombre_nivel VARCHAR(50);
    DECLARE v_duracion DECIMAL(4,2);
    DECLARE v_ejecutores INT;
    DECLARE v_fecha_inicio DATE;
    DECLARE v_fecha_fin DATE;
    DECLARE cur CURSOR FOR
        SELECT nm.id, nm.categoria_id, nm.frecuencia, nm.nombre_nivel,
               nm.duracion_estimada_horas, nm.cantidad_ejecutores_requeridos
        FROM niveles_mantenimiento nm
        WHERE nm.estado = 'activo' AND nm.es_automatico = TRUE;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_nivel_id, v_categoria_id, v_frecuencia, v_nombre_nivel, v_duracion, v_ejecutores;
        IF done THEN LEAVE read_loop; END IF;

        -- Generar fechas según frecuencia
        CASE
            WHEN v_frecuencia = 'mensual' THEN
                SET v_fecha_inicio = DATE(CONCAT(p_year, '-01-01'));
                WHILE v_fecha_inicio <= DATE(CONCAT(p_year, '-12-31')) DO
                    CALL sp_insertar_orden_preventiva(v_nivel_id, v_categoria_id, v_fecha_inicio, v_duracion, v_ejecutores);
                    SET v_fecha_inicio = DATE_ADD(v_fecha_inicio, INTERVAL 1 MONTH);
                END WHILE;
            WHEN v_frecuencia = 'trimestral' THEN
                SET v_fecha_inicio = DATE(CONCAT(p_year, '-01-01'));
                WHILE v_fecha_inicio <= DATE(CONCAT(p_year, '-12-31')) DO
                    CALL sp_insertar_orden_preventiva(v_nivel_id, v_categoria_id, v_fecha_inicio, v_duracion, v_ejecutores);
                    SET v_fecha_inicio = DATE_ADD(v_fecha_inicio, INTERVAL 3 MONTH);
                END WHILE;
            WHEN v_frecuencia = 'semestral' THEN
                SET v_fecha_inicio = DATE(CONCAT(p_year, '-01-01'));
                WHILE v_fecha_inicio <= DATE(CONCAT(p_year, '-12-31')) DO
                    CALL sp_insertar_orden_preventiva(v_nivel_id, v_categoria_id, v_fecha_inicio, v_duracion, v_ejecutores);
                    SET v_fecha_inicio = DATE_ADD(v_fecha_inicio, INTERVAL 6 MONTH);
                END WHILE;
            WHEN v_frecuencia = 'anual' THEN
                SET v_fecha_inicio = DATE(CONCAT(p_year, '-01-01'));
                CALL sp_insertar_orden_preventiva(v_nivel_id, v_categoria_id, v_fecha_inicio, v_duracion, v_ejecutores);
            ELSE BEGIN END;
        END CASE;
    END LOOP;
    CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 15:07:37
