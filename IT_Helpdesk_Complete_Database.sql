-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: helpdesk_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `asset`
--

DROP TABLE IF EXISTS `asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `asset` (
  `asset_id` int NOT NULL AUTO_INCREMENT,
  `asset_tag` varchar(50) NOT NULL,
  `asset_name` varchar(100) NOT NULL,
  `asset_type` varchar(50) DEFAULT NULL,
  `serial_number` varchar(100) DEFAULT NULL,
  `assigned_user_id` int DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `purchase_date` date DEFAULT NULL,
  `asset_status` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`asset_id`),
  UNIQUE KEY `asset_tag` (`asset_tag`),
  UNIQUE KEY `serial_number` (`serial_number`),
  KEY `assigned_user_id` (`assigned_user_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `asset_ibfk_1` FOREIGN KEY (`assigned_user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `asset_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asset`
--

LOCK TABLES `asset` WRITE;
/*!40000 ALTER TABLE `asset` DISABLE KEYS */;
INSERT INTO `asset` VALUES (1,'AST-1001','Dell Latitude 5420','Laptop','DELL-001',1,2,'2025-01-15','Active'),(2,'AST-1002','HP EliteBook 840','Laptop','HP-001',2,3,'2024-11-20','Active'),(3,'AST-1003','Lenovo ThinkPad E14','Laptop','LEN-001',3,4,'2025-02-10','Active'),(4,'AST-1004','Dell OptiPlex 7090','Desktop','DELL-002',4,5,'2024-09-12','Active'),(5,'AST-1005','HP LaserJet Pro','Printer','HP-002',5,6,'2024-06-18','Active'),(6,'AST-1006','Cisco Router 2900','Router','CISCO-001',NULL,1,'2023-08-10','Active'),(7,'AST-1007','Dell PowerEdge Server','Server','DELL-003',NULL,1,'2023-04-05','Active'),(8,'AST-1008','Logitech Webcam','Accessory','LOG-001',6,2,'2025-03-01','Active'),(9,'AST-1009','HP ProDesk 600','Desktop','HP-003',7,3,'2024-12-10','Active'),(10,'AST-1010','Lenovo ThinkCentre','Desktop','LEN-002',8,4,'2024-07-22','Active'),(11,'AST-1011','Canon ImageRunner','Printer','CANON-001',NULL,5,'2023-10-15','Active'),(12,'AST-1012','Cisco Switch 2960','Network Device','CISCO-002',NULL,1,'2023-05-20','Active'),(13,'AST-1013','Acer Aspire 5','Laptop','ACER-001',9,5,'2025-01-30','Active'),(14,'AST-1014','Dell Latitude 5520','Laptop','DELL-004',10,6,'2024-10-11','Under Maintenance'),(15,'AST-1015','HP ProLiant Server','Server','HP-004',NULL,1,'2022-12-01','Active');
/*!40000 ALTER TABLE `asset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audit_log`
--

DROP TABLE IF EXISTS `audit_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audit_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `table_name` varchar(100) DEFAULT NULL,
  `record_id` int DEFAULT NULL,
  `old_value` text,
  `new_value` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `audit_log_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_log`
--

LOCK TABLES `audit_log` WRITE;
/*!40000 ALTER TABLE `audit_log` DISABLE KEYS */;
INSERT INTO `audit_log` VALUES (1,12,'ASSIGN','INCIDENT',1,'Previous incident state','Current subject: Wi-Fi disconnecting frequently','2026-10-20 10:00:00'),(2,11,'STATUS_CHANGE','INCIDENT',2,'Previous incident state','Current subject: Laptop overheating','2026-10-20 11:00:00'),(3,12,'UPDATE','INCIDENT',3,'Previous incident state','Current subject: Business application crashing','2026-10-20 12:00:00'),(4,11,'ASSIGN','INCIDENT',4,'Previous incident state','Current subject: Unable to access company account','2026-10-20 13:00:00'),(5,12,'STATUS_CHANGE','INCIDENT',5,'Previous incident state','Current subject: Printer paper jam','2026-10-20 14:00:00'),(6,11,'UPDATE','INCIDENT',6,'Previous incident state','Current subject: Emails not syncing','2026-10-21 10:00:00'),(7,12,'ASSIGN','INCIDENT',7,'Previous incident state','Current subject: Slow network connection','2026-10-21 11:00:00'),(8,11,'STATUS_CHANGE','INCIDENT',8,'Previous incident state','Current subject: Desktop not starting','2026-10-21 12:00:00'),(9,12,'UPDATE','INCIDENT',9,'Previous incident state','Current subject: Suspicious login activity','2026-10-21 13:00:00'),(10,11,'ASSIGN','INCIDENT',10,'Previous incident state','Current subject: Software update request','2026-10-21 14:00:00'),(11,12,'STATUS_CHANGE','INCIDENT',11,'Previous incident state','Current subject: Password reset required','2026-10-22 10:00:00'),(12,11,'UPDATE','INCIDENT',12,'Previous incident state','Current subject: Unable to send attachments','2026-10-22 11:00:00'),(13,12,'ASSIGN','INCIDENT',13,'Previous incident state','Current subject: Office network unavailable','2026-10-22 12:00:00'),(14,11,'STATUS_CHANGE','INCIDENT',14,'Previous incident state','Current subject: Keyboard keys not working','2026-10-22 13:00:00'),(15,12,'UPDATE','INCIDENT',15,'Previous incident state','Current subject: Printer not responding','2026-10-22 14:00:00'),(16,11,'ASSIGN','INCIDENT',16,'Previous incident state','Current subject: Application installation failure','2026-10-23 10:00:00'),(17,12,'STATUS_CHANGE','INCIDENT',17,'Previous incident state','Current subject: Possible malware detection','2026-10-23 11:00:00'),(18,11,'UPDATE','INCIDENT',18,'Previous incident state','Current subject: VPN access request','2026-10-23 12:00:00'),(19,12,'ASSIGN','INCIDENT',19,'Previous incident state','Current subject: Intermittent network issue','2026-10-23 13:00:00'),(20,11,'STATUS_CHANGE','INCIDENT',20,'Previous incident state','Current subject: Laptop battery draining quickly','2026-10-23 14:00:00'),(21,12,'UPDATE','INCIDENT',21,'Previous incident state','Current subject: Email account locked','2026-10-24 10:00:00'),(22,11,'ASSIGN','INCIDENT',22,'Previous incident state','Current subject: Request for software configuration','2026-10-24 11:00:00'),(23,12,'STATUS_CHANGE','INCIDENT',23,'Previous incident state','Current subject: VPN connection unstable','2026-10-24 12:00:00'),(24,11,'UPDATE','INCIDENT',24,'Previous incident state','Current subject: Printer toner replacement','2026-10-24 13:00:00'),(25,12,'ASSIGN','INCIDENT',25,'Previous incident state','Current subject: Suspicious email received','2026-10-24 14:00:00'),(32,NULL,'STATUS_CHANGE','INCIDENT',3,'Old status ID: 1','New status ID: 2','2026-11-05 10:20:24'),(33,NULL,'STATUS_CHANGE','INCIDENT',6,'Old status ID: 1','New status ID: 2','2026-11-05 10:23:21'),(35,NULL,'STATUS_CHANGE','INCIDENT',31,'Old status ID: 1','New status ID: 3','2026-11-06 20:50:48'),(36,NULL,'STATUS_CHANGE','INCIDENT',2,'Old status ID: 2','New status ID: 5','2026-11-08 15:40:06'),(37,NULL,'STATUS_CHANGE','INCIDENT',1,'Old status ID: 3','New status ID: 5','2026-11-08 15:47:59'),(38,NULL,'STATUS_CHANGE','INCIDENT',1,'Old status ID: 5','New status ID: 1','2026-11-10 15:10:45'),(40,NULL,'STATUS_CHANGE','INCIDENT',8,'Old status ID: 3','New status ID: 5','2026-11-10 15:53:44');
/*!40000 ALTER TABLE `audit_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `department_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'IT','Information Technology Department'),(2,'HR','Human Resources Department'),(3,'Finance','Finance and Accounting Department'),(4,'Marketing','Marketing and Communications Department'),(5,'Operations','Business Operations Department'),(6,'Sales','Sales and Business Development Department');
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `escalation`
--

DROP TABLE IF EXISTS `escalation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `escalation` (
  `escalation_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `escalated_by` int NOT NULL,
  `escalation_level` int NOT NULL,
  `reason` text,
  `escalated_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(30) DEFAULT 'Pending',
  PRIMARY KEY (`escalation_id`),
  KEY `incident_id` (`incident_id`),
  KEY `escalated_by` (`escalated_by`),
  CONSTRAINT `escalation_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `escalation_ibfk_2` FOREIGN KEY (`escalated_by`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `escalation`
--

LOCK TABLES `escalation` WRITE;
/*!40000 ALTER TABLE `escalation` DISABLE KEYS */;
INSERT INTO `escalation` VALUES (1,9,18,3,'Escalated for management review: Suspicious login activity','2026-10-21 13:00:00','Open'),(2,17,18,3,'Escalated for management review: Possible malware detection','2026-10-23 11:00:00','Open'),(3,29,18,2,'Escalated for management review: Network outage in operations','2026-10-25 13:00:00','Open'),(5,3,11,2,'Incident requires higher-level technical support.','2026-11-11 12:48:00','Pending');
/*!40000 ALTER TABLE `escalation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `comments` text,
  `submitted_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`feedback_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,10,10,4,'Good service. The issue was resolved.','2026-10-23 09:00:00'),(2,18,8,5,'Excellent support and quick resolution.','2026-10-25 09:00:00'),(3,22,2,4,'Good service. The issue was resolved.','2026-10-26 09:00:00'),(4,30,10,5,'Excellent support and quick resolution.','2026-10-27 09:00:00'),(5,5,5,3,'Issue resolved, but response could have been faster.','2026-10-21 15:00:00'),(6,11,1,3,'Issue resolved, but response could have been faster.','2026-10-23 10:00:00'),(7,14,4,3,'Issue resolved, but response could have been faster.','2026-10-23 14:00:00'),(8,16,6,4,'Good service. The issue was resolved.','2026-10-24 11:00:00'),(9,20,10,3,'Issue resolved, but response could have been faster.','2026-10-24 15:00:00'),(10,25,5,4,'Good service. The issue was resolved.','2026-10-25 14:00:00'),(11,28,8,4,'Good service. The issue was resolved.','2026-10-26 13:00:00'),(12,2,2,5,'Excellent support. The technician resolved the laptop overheating issue quickly.','2026-11-08 15:42:59'),(13,1,1,5,'Excellent support. The network connectivity issue was resolved quickly.','2026-11-08 15:49:33'),(14,8,8,5,'Very good support. The issue was resolved quickly.','2026-11-10 16:02:19');
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident`
--

DROP TABLE IF EXISTS `incident`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident` (
  `incident_id` int NOT NULL AUTO_INCREMENT,
  `ticket_number` varchar(30) NOT NULL,
  `user_id` int NOT NULL,
  `category_id` int NOT NULL,
  `priority_id` int NOT NULL,
  `status_id` int NOT NULL,
  `subject` varchar(150) NOT NULL,
  `description` text,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `assigned_technician_id` int DEFAULT NULL,
  PRIMARY KEY (`incident_id`),
  UNIQUE KEY `ticket_number` (`ticket_number`),
  KEY `user_id` (`user_id`),
  KEY `category_id` (`category_id`),
  KEY `fk_incident_technician` (`assigned_technician_id`),
  KEY `idx_incident_status` (`status_id`),
  KEY `idx_incident_priority` (`priority_id`),
  CONSTRAINT `fk_incident_technician` FOREIGN KEY (`assigned_technician_id`) REFERENCES `technician` (`technician_id`),
  CONSTRAINT `incident_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `incident_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `incident_category` (`category_id`),
  CONSTRAINT `incident_ibfk_3` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`),
  CONSTRAINT `incident_ibfk_4` FOREIGN KEY (`status_id`) REFERENCES `incident_status` (`status_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident`
--

LOCK TABLES `incident` WRITE;
/*!40000 ALTER TABLE `incident` DISABLE KEYS */;
INSERT INTO `incident` VALUES (1,'INC-1001',1,3,2,1,'Unauthorized Update Test','Testing incident ownership protection','2026-10-20 09:00:00','2026-11-11 14:20:26',2),(2,'INC-1002',2,1,2,5,'Laptop overheating','Laptop becomes unusually hot during normal usage.','2026-10-20 10:00:00','2026-11-08 15:40:06',2),(3,'INC-1003',3,2,3,2,'Business application crashing','Internal business application closes unexpectedly.','2026-10-20 11:00:00','2026-11-10 15:39:09',4),(4,'INC-1004',4,5,4,3,'Unable to access company account','Employee cannot access the company account.','2026-10-20 12:00:00','2026-10-20 12:30:00',4),(5,'INC-1005',5,7,1,5,'Printer paper jam','Printer repeatedly shows a paper jam warning.','2026-10-20 13:00:00','2026-10-20 15:00:00',2),(6,'INC-1006',6,6,2,2,'Emails not syncing','New emails are not appearing in the desktop email client.','2026-10-21 09:00:00','2026-11-05 10:23:21',1),(7,'INC-1007',7,3,3,2,'Slow network connection','Network speed is very slow in the department.','2026-10-21 10:00:00','2026-10-21 10:30:00',1),(8,'INC-1008',8,1,2,5,'Desktop not starting','Desktop computer does not power on.','2026-10-21 11:00:00','2026-11-10 15:53:44',2),(9,'INC-1009',9,4,4,7,'Suspicious login activity','Unrecognized login attempts detected on the company account.','2026-10-21 12:00:00','2026-10-21 12:30:00',4),(10,'INC-1010',10,2,1,6,'Software update request','Request to update installed office software.','2026-10-21 13:00:00','2026-10-22 09:00:00',3),(11,'INC-1011',1,5,3,5,'Password reset required','Employee forgot the company account password.','2026-10-22 09:00:00','2026-10-22 10:00:00',4),(12,'INC-1012',2,6,3,4,'Unable to send attachments','Email attachments fail to upload when sending messages.','2026-10-22 10:00:00','2026-11-05 10:26:58',NULL),(13,'INC-1013',3,3,4,3,'Office network unavailable','Entire office floor has lost network connectivity.','2026-10-22 11:00:00','2026-10-22 11:15:00',1),(14,'INC-1014',4,1,1,5,'Keyboard keys not working','Several keys on the employee keyboard are unresponsive.','2026-10-22 12:00:00','2026-10-22 14:00:00',2),(15,'INC-1015',5,7,4,2,'Printer not responding','Network printer does not respond to print requests.','2026-10-22 13:00:00','2026-11-05 10:30:45',2),(16,'INC-1016',6,2,3,5,'Application installation failure','The required business application fails during installation.','2026-10-23 09:00:00','2026-10-23 11:00:00',3),(17,'INC-1017',7,4,4,7,'Possible malware detection','Endpoint security software detected suspicious activity.','2026-10-23 10:00:00','2026-10-23 10:30:00',4),(18,'INC-1018',8,5,2,6,'VPN access request','Employee needs VPN access for remote work.','2026-10-23 11:00:00','2026-10-24 09:00:00',1),(19,'INC-1019',9,3,1,1,'Intermittent network issue','Network connectivity drops occasionally.','2026-10-23 12:00:00','2026-10-23 12:00:00',NULL),(20,'INC-1020',10,1,3,5,'Laptop battery draining quickly','Laptop battery loses charge unusually fast.','2026-10-23 13:00:00','2026-10-23 15:00:00',2),(21,'INC-1021',1,6,2,3,'Email account locked','Employee email account is locked after repeated login attempts.','2026-10-24 09:00:00','2026-10-24 09:30:00',3),(22,'INC-1022',2,2,1,6,'Request for software configuration','Employee requests configuration changes in office software.','2026-10-24 10:00:00','2026-10-25 09:00:00',3),(23,'INC-1023',3,3,3,2,'VPN connection unstable','VPN connection disconnects during remote sessions.','2026-10-24 11:00:00','2026-10-24 11:30:00',1),(24,'INC-1024',4,7,1,1,'Printer toner replacement','Printer toner is low and needs replacement.','2026-10-24 12:00:00','2026-10-24 12:00:00',NULL),(25,'INC-1025',5,4,4,5,'Suspicious email received','Employee received a suspicious email containing an unknown link.','2026-10-24 13:00:00','2026-10-24 14:00:00',4),(26,'INC-1026',6,5,2,4,'Shared folder access denied','Employee cannot access a shared departmental folder.','2026-10-25 09:00:00','2026-10-25 09:30:00',NULL),(27,'INC-1027',7,1,3,3,'Monitor display flickering','External monitor flickers during normal operation.','2026-10-25 10:00:00','2026-10-25 10:30:00',2),(28,'INC-1028',8,2,2,5,'Office application not opening','Office application fails to launch on the desktop.','2026-10-25 11:00:00','2026-10-25 13:00:00',3),(29,'INC-1029',9,3,3,7,'Network outage in operations','Operations department has lost access to network services.','2026-10-25 12:00:00','2026-10-25 12:30:00',1),(30,'INC-1030',10,6,1,6,'Email signature update','Employee requests an update to their email signature.','2026-10-25 13:00:00','2026-10-26 09:00:00',3),(33,'INC-TEST-999',1,1,2,1,'Permission Test','Testing viewer restrictions','2026-11-11 14:19:25','2026-11-11 14:19:25',NULL),(38,'INC-AGENT-TEST',1,1,2,1,'Agent Update Test Successful','Testing agent insert privileges','2026-11-11 14:26:05','2026-11-11 14:26:22',NULL);
/*!40000 ALTER TABLE `incident` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_asset`
--

DROP TABLE IF EXISTS `incident_asset`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_asset` (
  `incident_id` int NOT NULL,
  `asset_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`asset_id`),
  KEY `asset_id` (`asset_id`),
  CONSTRAINT `incident_asset_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `incident_asset_ibfk_2` FOREIGN KEY (`asset_id`) REFERENCES `asset` (`asset_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_asset`
--

LOCK TABLES `incident_asset` WRITE;
/*!40000 ALTER TABLE `incident_asset` DISABLE KEYS */;
INSERT INTO `incident_asset` VALUES (11,1),(21,1),(2,2),(12,2),(3,3),(4,4),(14,4),(5,5),(24,5),(1,6),(13,6),(18,6),(23,6),(9,7),(26,7),(6,8),(16,8),(8,9),(22,9),(28,9),(10,10),(27,10),(15,11),(1,12),(7,12),(13,12),(19,12),(29,12),(20,13),(30,13),(25,14),(17,15);
/*!40000 ALTER TABLE `incident_asset` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_category`
--

DROP TABLE IF EXISTS `incident_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`category_id`),
  UNIQUE KEY `category_name` (`category_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_category`
--

LOCK TABLES `incident_category` WRITE;
/*!40000 ALTER TABLE `incident_category` DISABLE KEYS */;
INSERT INTO `incident_category` VALUES (1,'Hardware','Physical computer and device issues'),(2,'Software','Application and software problems'),(3,'Network','Internet and connectivity issues'),(4,'Security','Security-related incidents'),(5,'Access/Login','Account and authentication problems'),(6,'Email','Corporate email-related issues'),(7,'Printer','Printer and printing issues');
/*!40000 ALTER TABLE `incident_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_history`
--

DROP TABLE IF EXISTS `incident_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `changed_by` int NOT NULL,
  `old_status_id` int DEFAULT NULL,
  `new_status_id` int NOT NULL,
  `remarks` text,
  `changed_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `old_technician_id` int DEFAULT NULL,
  `new_technician_id` int DEFAULT NULL,
  PRIMARY KEY (`history_id`),
  KEY `incident_id` (`incident_id`),
  KEY `changed_by` (`changed_by`),
  KEY `old_status_id` (`old_status_id`),
  KEY `new_status_id` (`new_status_id`),
  KEY `old_technician_id` (`old_technician_id`),
  KEY `new_technician_id` (`new_technician_id`),
  CONSTRAINT `incident_history_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `incident_history_ibfk_2` FOREIGN KEY (`changed_by`) REFERENCES `user` (`user_id`),
  CONSTRAINT `incident_history_ibfk_3` FOREIGN KEY (`old_status_id`) REFERENCES `incident_status` (`status_id`),
  CONSTRAINT `incident_history_ibfk_4` FOREIGN KEY (`new_status_id`) REFERENCES `incident_status` (`status_id`),
  CONSTRAINT `incident_history_ibfk_5` FOREIGN KEY (`old_technician_id`) REFERENCES `technician` (`technician_id`),
  CONSTRAINT `incident_history_ibfk_6` FOREIGN KEY (`new_technician_id`) REFERENCES `technician` (`technician_id`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_history`
--

LOCK TABLES `incident_history` WRITE;
/*!40000 ALTER TABLE `incident_history` DISABLE KEYS */;
INSERT INTO `incident_history` VALUES (1,1,11,1,3,'Incident reviewed and processed by helpdesk agent.','2026-10-20 09:30:00',NULL,1),(2,2,11,1,2,'Incident reviewed and processed by helpdesk agent.','2026-10-20 10:30:00',NULL,2),(3,3,11,1,1,'Incident reviewed and processed by helpdesk agent.','2026-10-20 11:30:00',NULL,NULL),(4,4,11,1,3,'Incident reviewed and processed by helpdesk agent.','2026-10-20 12:30:00',NULL,4),(5,5,11,1,5,'Incident reviewed and processed by helpdesk agent.','2026-10-20 13:30:00',NULL,2),(6,6,11,1,1,'Incident reviewed and processed by helpdesk agent.','2026-10-21 09:30:00',NULL,NULL),(7,7,11,1,2,'Incident reviewed and processed by helpdesk agent.','2026-10-21 10:30:00',NULL,1),(8,8,11,1,3,'Incident reviewed and processed by helpdesk agent.','2026-10-21 11:30:00',NULL,2),(9,9,11,1,7,'Incident reviewed and processed by helpdesk agent.','2026-10-21 12:30:00',NULL,4),(10,10,11,1,6,'Incident reviewed and processed by helpdesk agent.','2026-10-21 13:30:00',NULL,3),(11,11,11,1,5,'Incident reviewed and processed by helpdesk agent.','2026-10-22 09:30:00',NULL,4),(12,12,11,1,4,'Incident reviewed and processed by helpdesk agent.','2026-10-22 10:30:00',NULL,NULL),(13,13,11,1,3,'Incident reviewed and processed by helpdesk agent.','2026-10-22 11:30:00',NULL,1),(14,14,11,1,5,'Incident reviewed and processed by helpdesk agent.','2026-10-22 12:30:00',NULL,2),(15,15,11,1,2,'Incident reviewed and processed by helpdesk agent.','2026-10-22 13:30:00',NULL,2),(16,16,11,1,5,'Incident reviewed and processed by helpdesk agent.','2026-10-23 09:30:00',NULL,3),(17,17,11,1,7,'Incident reviewed and processed by helpdesk agent.','2026-10-23 10:30:00',NULL,4),(18,18,11,1,6,'Incident reviewed and processed by helpdesk agent.','2026-10-23 11:30:00',NULL,1),(19,19,11,1,1,'Incident reviewed and processed by helpdesk agent.','2026-10-23 12:30:00',NULL,NULL),(20,20,11,1,5,'Incident reviewed and processed by helpdesk agent.','2026-10-23 13:30:00',NULL,2),(21,1,18,1,3,'Incident status reviewed by IT management.','2026-10-20 11:00:00',NULL,1),(22,2,18,1,2,'Incident status reviewed by IT management.','2026-10-20 12:00:00',NULL,2),(23,3,18,1,1,'Incident status reviewed by IT management.','2026-10-20 13:00:00',NULL,NULL),(24,4,18,1,3,'Incident status reviewed by IT management.','2026-10-20 14:00:00',NULL,4),(25,5,18,1,5,'Incident status reviewed by IT management.','2026-10-20 15:00:00',NULL,2),(26,6,18,1,1,'Incident status reviewed by IT management.','2026-10-21 11:00:00',NULL,NULL),(27,7,18,1,2,'Incident status reviewed by IT management.','2026-10-21 12:00:00',NULL,1),(28,8,18,1,3,'Incident status reviewed by IT management.','2026-10-21 13:00:00',NULL,2),(29,9,18,1,7,'Incident status reviewed by IT management.','2026-10-21 14:00:00',NULL,4),(30,10,18,1,6,'Incident status reviewed by IT management.','2026-10-21 15:00:00',NULL,3),(31,11,18,1,5,'Incident status reviewed by IT management.','2026-10-22 11:00:00',NULL,4),(32,12,18,1,4,'Incident status reviewed by IT management.','2026-10-22 12:00:00',NULL,NULL),(33,13,18,1,3,'Incident status reviewed by IT management.','2026-10-22 13:00:00',NULL,1),(34,14,18,1,5,'Incident status reviewed by IT management.','2026-10-22 14:00:00',NULL,2),(35,15,18,1,2,'Incident status reviewed by IT management.','2026-10-22 15:00:00',NULL,2),(36,16,18,1,5,'Incident status reviewed by IT management.','2026-10-23 11:00:00',NULL,3),(37,17,18,1,7,'Incident status reviewed by IT management.','2026-10-23 12:00:00',NULL,4),(38,18,18,1,6,'Incident status reviewed by IT management.','2026-10-23 13:00:00',NULL,1),(39,19,18,1,1,'Incident status reviewed by IT management.','2026-10-23 14:00:00',NULL,NULL),(40,20,18,1,5,'Incident status reviewed by IT management.','2026-10-23 15:00:00',NULL,2),(64,3,11,2,2,'Technician assignment changed.','2026-11-05 10:22:03',NULL,1),(65,6,11,1,1,'Technician assignment changed.','2026-11-05 10:23:09',NULL,1),(66,1,11,3,3,'Technician assignment changed.','2026-11-08 15:23:53',1,2),(67,3,11,2,2,'Technician assignment changed.','2026-11-10 15:27:15',1,2),(68,3,11,2,2,'Technician assignment changed.','2026-11-10 15:36:07',2,3),(69,3,18,2,2,'Technician assignment changed.','2026-11-10 15:39:09',3,4);
/*!40000 ALTER TABLE `incident_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_problem`
--

DROP TABLE IF EXISTS `incident_problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_problem` (
  `incident_id` int NOT NULL,
  `problem_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`problem_id`),
  KEY `problem_id` (`problem_id`),
  CONSTRAINT `incident_problem_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `incident_problem_ibfk_2` FOREIGN KEY (`problem_id`) REFERENCES `problem` (`problem_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_problem`
--

LOCK TABLES `incident_problem` WRITE;
/*!40000 ALTER TABLE `incident_problem` DISABLE KEYS */;
INSERT INTO `incident_problem` VALUES (1,1),(7,1),(13,1),(19,1),(29,1),(5,2),(15,2),(3,3),(16,3),(23,4);
/*!40000 ALTER TABLE `incident_problem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_service`
--

DROP TABLE IF EXISTS `incident_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_service` (
  `incident_id` int NOT NULL,
  `service_id` int NOT NULL,
  PRIMARY KEY (`incident_id`,`service_id`),
  KEY `service_id` (`service_id`),
  CONSTRAINT `incident_service_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `incident_service_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_service`
--

LOCK TABLES `incident_service` WRITE;
/*!40000 ALTER TABLE `incident_service` DISABLE KEYS */;
INSERT INTO `incident_service` VALUES (1,1),(7,1),(13,1),(19,1),(23,1),(29,1),(4,2),(11,2),(18,2),(26,2),(2,3),(5,3),(8,3),(14,3),(15,3),(20,3),(24,3),(27,3),(3,4),(6,4),(10,4),(12,4),(16,4),(21,4),(22,4),(28,4),(30,4),(9,5),(17,5),(25,5);
/*!40000 ALTER TABLE `incident_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incident_status`
--

DROP TABLE IF EXISTS `incident_status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `incident_status` (
  `status_id` int NOT NULL AUTO_INCREMENT,
  `status_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`status_id`),
  UNIQUE KEY `status_name` (`status_name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incident_status`
--

LOCK TABLES `incident_status` WRITE;
/*!40000 ALTER TABLE `incident_status` DISABLE KEYS */;
INSERT INTO `incident_status` VALUES (1,'Open','Newly created incident'),(2,'Assigned','Incident assigned to a technician'),(3,'In Progress','Technician is investigating the issue'),(4,'Pending','Waiting for additional information'),(5,'Resolved','Issue has been resolved'),(6,'Closed','Incident has been closed'),(7,'Escalated','Incident has been escalated');
/*!40000 ALTER TABLE `incident_status` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `open_incidents`
--

DROP TABLE IF EXISTS `open_incidents`;
/*!50001 DROP VIEW IF EXISTS `open_incidents`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `open_incidents` AS SELECT 
 1 AS `incident_id`,
 1 AS `ticket_number`,
 1 AS `subject`,
 1 AS `employee_name`,
 1 AS `priority_name`,
 1 AS `created_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `priority`
--

DROP TABLE IF EXISTS `priority`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `priority` (
  `priority_id` int NOT NULL AUTO_INCREMENT,
  `priority_name` varchar(30) NOT NULL,
  `response_time_hours` int NOT NULL,
  `resolution_time_hours` int NOT NULL,
  PRIMARY KEY (`priority_id`),
  UNIQUE KEY `priority_name` (`priority_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `priority`
--

LOCK TABLES `priority` WRITE;
/*!40000 ALTER TABLE `priority` DISABLE KEYS */;
INSERT INTO `priority` VALUES (1,'Low',24,72),(2,'Medium',8,24),(3,'High',2,8),(4,'Critical',1,4);
/*!40000 ALTER TABLE `priority` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `problem`
--

DROP TABLE IF EXISTS `problem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `problem` (
  `problem_id` int NOT NULL AUTO_INCREMENT,
  `problem_title` varchar(150) NOT NULL,
  `description` text,
  `root_cause` text,
  `problem_status` varchar(30) DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`problem_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problem`
--

LOCK TABLES `problem` WRITE;
/*!40000 ALTER TABLE `problem` DISABLE KEYS */;
INSERT INTO `problem` VALUES (1,'Recurring Wi-Fi Disconnections','Multiple employees are experiencing frequent Wi-Fi disconnections.','Faulty network access point configuration.','Open','2026-10-20 09:00:00'),(2,'Printer Paper Jam Issue','Office printer repeatedly reports paper jams.','Worn-out paper feed rollers.','Under Investigation','2026-10-21 10:30:00'),(3,'Application Login Failure','Employees cannot log in to the internal business application.','Authentication service configuration error.','Open','2026-10-22 11:00:00'),(4,'VPN Connection Failure','Remote employees are unable to establish VPN connections.','VPN gateway certificate issue.','Resolved','2026-10-23 08:30:00'),(5,'Slow Network Performance','Users across departments are reporting slow network speeds.','Network bandwidth congestion.','Under Investigation','2026-10-24 14:00:00'),(7,'Test Network Problem','Testing problem creation functionality','Network configuration issue','Open','2026-11-11 13:35:30');
/*!40000 ALTER TABLE `problem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resolution`
--

DROP TABLE IF EXISTS `resolution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resolution` (
  `resolution_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `technician_id` int NOT NULL,
  `resolution_details` text NOT NULL,
  `resolved_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`resolution_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  KEY `technician_id` (`technician_id`),
  CONSTRAINT `resolution_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `resolution_ibfk_2` FOREIGN KEY (`technician_id`) REFERENCES `technician` (`technician_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resolution`
--

LOCK TABLES `resolution` WRITE;
/*!40000 ALTER TABLE `resolution` DISABLE KEYS */;
INSERT INTO `resolution` VALUES (1,10,3,'Issue resolved: Software update request','2026-10-22 09:00:00'),(2,18,1,'Issue resolved: VPN access request','2026-10-24 09:00:00'),(3,22,3,'Issue resolved: Request for software configuration','2026-10-25 09:00:00'),(4,30,3,'Issue resolved: Email signature update','2026-10-26 09:00:00'),(5,5,2,'Issue resolved: Printer paper jam','2026-10-20 15:00:00'),(6,11,4,'Issue resolved: Password reset required','2026-10-22 10:00:00'),(7,14,2,'Issue resolved: Keyboard keys not working','2026-10-22 14:00:00'),(8,16,3,'Issue resolved: Application installation failure','2026-10-23 11:00:00'),(9,20,2,'Issue resolved: Laptop battery draining quickly','2026-10-23 15:00:00'),(10,25,4,'Issue resolved: Suspicious email received','2026-10-24 14:00:00'),(11,28,3,'Issue resolved: Office application not opening','2026-10-25 13:00:00'),(12,2,2,'The laptop overheating issue was resolved after cleaning the cooling fan and replacing the thermal paste. System temperature was tested and found normal.','2026-11-08 15:40:06'),(13,1,2,'Network connectivity issue resolved by checking router configuration and restarting the network service.','2026-11-08 15:47:59'),(15,8,2,'Network connectivity issue resolved after troubleshooting.','2026-11-10 15:53:44');
/*!40000 ALTER TABLE `resolution` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Employee','Can create and track support tickets'),(2,'Helpdesk Agent','Can review and assign support tickets'),(3,'Technician','Can investigate and resolve incidents'),(4,'IT Manager','Can monitor teams and escalations'),(5,'Administrator','Can manage system configurations and users');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `team_id` int DEFAULT NULL,
  `service_status` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `service_name` (`service_name`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `service_ibfk_1` FOREIGN KEY (`team_id`) REFERENCES `support_team` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'Corporate Wi-Fi','Company wireless network service',1,'Active'),(2,'VPN Access','Remote network access service',1,'Active'),(3,'Hardware Maintenance','Computer and hardware maintenance service',2,'Active'),(4,'Business Applications','Internal business software applications',3,'Active'),(5,'Endpoint Security','Endpoint protection and security service',4,'Active');
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sla`
--

DROP TABLE IF EXISTS `sla`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sla` (
  `sla_id` int NOT NULL AUTO_INCREMENT,
  `sla_name` varchar(100) NOT NULL,
  `priority_id` int NOT NULL,
  `response_time_hours` int NOT NULL,
  `resolution_time_hours` int NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`sla_id`),
  KEY `priority_id` (`priority_id`),
  CONSTRAINT `sla_ibfk_1` FOREIGN KEY (`priority_id`) REFERENCES `priority` (`priority_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sla`
--

LOCK TABLES `sla` WRITE;
/*!40000 ALTER TABLE `sla` DISABLE KEYS */;
INSERT INTO `sla` VALUES (1,'SLA-Low',1,24,72,1),(2,'SLA-Medium',2,8,24,1),(3,'SLA-High',3,2,8,1),(4,'SLA-Critical',4,1,4,1);
/*!40000 ALTER TABLE `sla` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `sla_monitoring`
--

DROP TABLE IF EXISTS `sla_monitoring`;
/*!50001 DROP VIEW IF EXISTS `sla_monitoring`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `sla_monitoring` AS SELECT 
 1 AS `ticket_number`,
 1 AS `subject`,
 1 AS `priority_name`,
 1 AS `status_name`,
 1 AS `response_due_at`,
 1 AS `resolution_due_at`,
 1 AS `first_response_at`,
 1 AS `resolved_at`,
 1 AS `response_breached`,
 1 AS `resolution_breached`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `sla_tracking`
--

DROP TABLE IF EXISTS `sla_tracking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sla_tracking` (
  `tracking_id` int NOT NULL AUTO_INCREMENT,
  `incident_id` int NOT NULL,
  `sla_id` int NOT NULL,
  `response_due_at` datetime NOT NULL,
  `resolution_due_at` datetime NOT NULL,
  `first_response_at` datetime DEFAULT NULL,
  `resolved_at` datetime DEFAULT NULL,
  `response_breached` tinyint(1) DEFAULT '0',
  `resolution_breached` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`tracking_id`),
  UNIQUE KEY `incident_id` (`incident_id`),
  KEY `sla_id` (`sla_id`),
  CONSTRAINT `sla_tracking_ibfk_1` FOREIGN KEY (`incident_id`) REFERENCES `incident` (`incident_id`),
  CONSTRAINT `sla_tracking_ibfk_2` FOREIGN KEY (`sla_id`) REFERENCES `sla` (`sla_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sla_tracking`
--

LOCK TABLES `sla_tracking` WRITE;
/*!40000 ALTER TABLE `sla_tracking` DISABLE KEYS */;
INSERT INTO `sla_tracking` VALUES (1,5,1,'2026-10-21 13:00:00','2026-10-23 13:00:00','2026-10-20 14:00:00','2026-10-20 16:00:00',0,0),(2,10,1,'2026-10-22 13:00:00','2026-10-24 13:00:00','2026-10-21 14:00:00','2026-10-21 16:00:00',0,0),(3,14,1,'2026-10-23 12:00:00','2026-10-25 12:00:00','2026-10-22 13:00:00','2026-10-22 15:00:00',0,0),(4,19,1,'2026-10-24 12:00:00','2026-10-26 12:00:00',NULL,NULL,0,0),(5,22,1,'2026-10-25 10:00:00','2026-10-27 10:00:00','2026-10-24 11:00:00','2026-10-24 13:00:00',0,0),(6,24,1,'2026-10-25 12:00:00','2026-10-27 12:00:00',NULL,NULL,0,0),(7,30,1,'2026-10-26 13:00:00','2026-10-28 13:00:00','2026-10-25 14:00:00','2026-10-25 16:00:00',0,0),(8,2,2,'2026-10-20 18:00:00','2026-10-21 10:00:00','2026-10-20 11:00:00',NULL,0,0),(9,6,2,'2026-10-21 17:00:00','2026-10-22 09:00:00',NULL,NULL,0,0),(10,8,2,'2026-10-21 19:00:00','2026-10-22 11:00:00','2026-10-21 12:00:00',NULL,0,0),(11,12,2,'2026-10-22 18:00:00','2026-10-23 10:00:00','2026-10-22 11:00:00',NULL,0,0),(12,15,2,'2026-10-22 21:00:00','2026-10-23 13:00:00','2026-10-22 14:00:00',NULL,0,0),(13,18,2,'2026-10-23 19:00:00','2026-10-24 11:00:00','2026-10-23 12:00:00','2026-10-23 14:00:00',0,0),(14,21,2,'2026-10-24 17:00:00','2026-10-25 09:00:00','2026-10-24 10:00:00',NULL,0,0),(15,26,2,'2026-10-25 17:00:00','2026-10-26 09:00:00','2026-10-25 10:00:00',NULL,0,0),(16,28,2,'2026-10-25 19:00:00','2026-10-26 11:00:00','2026-10-25 12:00:00','2026-10-25 14:00:00',0,0),(17,1,3,'2026-10-20 11:00:00','2026-10-20 17:00:00','2026-10-20 10:00:00',NULL,0,0),(18,3,3,'2026-10-20 13:00:00','2026-10-20 19:00:00',NULL,NULL,0,0),(19,7,3,'2026-10-21 12:00:00','2026-10-21 18:00:00','2026-10-21 11:00:00',NULL,0,0),(20,11,3,'2026-10-22 11:00:00','2026-10-22 17:00:00','2026-10-22 10:00:00','2026-10-22 12:00:00',0,0),(21,16,3,'2026-10-23 11:00:00','2026-10-23 17:00:00','2026-10-23 10:00:00','2026-10-23 12:00:00',0,0),(22,20,3,'2026-10-23 15:00:00','2026-10-23 21:00:00','2026-10-23 14:00:00','2026-10-23 16:00:00',0,0),(23,23,3,'2026-10-24 13:00:00','2026-10-24 19:00:00','2026-10-24 12:00:00',NULL,0,0),(24,27,3,'2026-10-25 12:00:00','2026-10-25 18:00:00','2026-10-25 11:00:00',NULL,0,0),(25,29,3,'2026-10-25 14:00:00','2026-10-25 20:00:00','2026-10-25 13:00:00',NULL,0,0),(26,4,4,'2026-10-20 13:00:00','2026-10-20 16:00:00','2026-10-20 13:00:00',NULL,0,0),(27,9,4,'2026-10-21 13:00:00','2026-10-21 16:00:00','2026-10-21 13:00:00',NULL,0,0),(28,13,4,'2026-10-22 12:00:00','2026-10-22 15:00:00','2026-10-22 12:00:00',NULL,0,0),(29,17,4,'2026-10-23 11:00:00','2026-10-23 14:00:00','2026-10-23 11:00:00',NULL,0,0),(30,25,4,'2026-10-24 14:00:00','2026-10-24 17:00:00','2026-10-24 14:00:00','2026-10-24 16:00:00',0,0);
/*!40000 ALTER TABLE `sla_tracking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_team`
--

DROP TABLE IF EXISTS `support_team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_team` (
  `team_id` int NOT NULL AUTO_INCREMENT,
  `team_name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `manager_id` int DEFAULT NULL,
  PRIMARY KEY (`team_id`),
  UNIQUE KEY `team_name` (`team_name`),
  KEY `manager_id` (`manager_id`),
  CONSTRAINT `support_team_ibfk_1` FOREIGN KEY (`manager_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_team`
--

LOCK TABLES `support_team` WRITE;
/*!40000 ALTER TABLE `support_team` DISABLE KEYS */;
INSERT INTO `support_team` VALUES (1,'Network Support','Handles network and connectivity issues',18),(2,'Hardware Support','Handles computer and hardware problems',18),(3,'Software Support','Handles software and application issues',19),(4,'Security Support','Handles cybersecurity and access issues',19);
/*!40000 ALTER TABLE `support_team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician`
--

DROP TABLE IF EXISTS `technician`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician` (
  `technician_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `team_id` int DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `availability_status` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`technician_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `team_id` (`team_id`),
  CONSTRAINT `technician_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `technician_ibfk_2` FOREIGN KEY (`team_id`) REFERENCES `support_team` (`team_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician`
--

LOCK TABLES `technician` WRITE;
/*!40000 ALTER TABLE `technician` DISABLE KEYS */;
INSERT INTO `technician` VALUES (1,14,1,'Network and Infrastructure','Inactive'),(2,15,1,'Hardware Support','Available'),(3,16,3,'Software troubleshooting','Available'),(4,17,4,'Cybersecurity','Available');
/*!40000 ALTER TABLE `technician` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `department_id` int DEFAULT NULL,
  `role_id` int DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `department_id` (`department_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`),
  CONSTRAINT `user_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Rahul Sharma','rahul@company.com','9876500001',2,1,'57f2212205ac5d2c5ce7abb83a53d79de95d80ec0837a64cefbeb05498a7577b','2026-11-04 21:47:02'),(2,'Priya Verma','priya@company.com','9876500002',3,1,'8709ee7fc841ac05e94637c8e3950469f982ca9ab1ce0c30c3618d0024e4fd50','2026-11-04 21:47:02'),(3,'Aman Singh','aman@company.com','9876500003',4,1,'872da05ee4e14e8735a9c392419bbf7e3f677b2141fa42a2adf5772b07d18ab8','2026-11-04 21:47:02'),(4,'Neha Kapoor','neha@company.com','9876500004',5,1,'64ed06cd1b849e8e16f4f25ac0f1bcfea432b19e7b0db5f40c335f874c18c808','2026-11-04 21:47:02'),(5,'Rohan Mehta','rohan@company.com','9876500005',6,1,'8a81961bd4e020359521c4c2d216417a028fd859bf5216ea2299211ed645ba57','2026-11-04 21:47:02'),(6,'Sneha Gupta','sneha@company.com','9876500006',2,1,'00d8b91d13fc9ed6e6e62fb20a2e8c24bd723bc8fa20aa6b3ed22dc09d2c57b6','2026-11-04 21:47:02'),(7,'Arjun Malhotra','arjun@company.com','9876500007',3,1,'0abcd51616d7c0cc3179f6c670fc0282522d9e7c7c248bcf158cc155ce46c3f3','2026-11-04 21:47:02'),(8,'Kavita Rao','kavita@company.com','9876500008',4,1,'$2b$10$SPSY1Pnm5tlimskXNKYSoObeRETMEXKEY/wcehKPe9U4hSz3YKuMW','2026-11-04 21:47:02'),(9,'Vikram Das','vikram@company.com','9876500009',5,1,'a495c1bc31c43b18acbe9c46f9b2efa45915846ccff3cada16baa3e0e7c311d5','2026-11-04 21:47:02'),(10,'Ananya Roy','ananya@company.com','9876500010',6,1,'ae9c9fea778cb650f9b3924062d0d14463489448d86aafdb238dd2441eb40810','2026-11-04 21:47:02'),(11,'Karan Malhotra','karan@company.com','9876500011',1,2,'$2b$10$ZiB4Bqja8QZB595C67ribObjmdHGMfj359wGMGjtQnTyAVt3ew8lC','2026-11-04 21:47:02'),(12,'Meera Joshi','meera@company.com','9876500012',1,2,'865e9c397e1e90b8a341b67cd9fce41f059f15b22c30b7ee22cb4d59cc3a346a','2026-11-04 21:47:02'),(13,'Sahil Khanna','sahil@company.com','9876500013',1,2,'3356d1f000401bc0a39688691a178ffa5ee9e3b7a9f9fdd207cbe19e0b92da1b','2026-11-04 21:47:02'),(14,'Aditya Nair','aditya@company.com','9876500014',1,3,'9652b5349cfb9f63ed31fc857ea5dd0c4c1fd91bfe03b9b5d2348187dcd69cd0','2026-11-04 21:47:02'),(15,'Pooja Menon','pooja@company.com','9876500015',1,3,'$2b$10$CzjEpChwz0NcWUI.i/dj9.qjot3iJ8yoguOq93FgrRYYaa0CtZ2T6','2026-11-04 21:47:02'),(16,'Dev Patel','dev@company.com','9876500016',1,3,'b954696abde3e532cabe0b1d3ca6493d5fe0c9533b57a952cb3eb1387cf0d570','2026-11-04 21:47:02'),(17,'Ishita Sen','ishita@company.com','9876500017',1,3,'e392795c029f8849a31cb7b740c2827a0929e57b4e1dbb426442ee0b59a95c6d','2026-11-04 21:47:02'),(18,'Rajiv Khanna','rajiv@company.com','9876500018',1,4,'$2b$10$rRfKfwqX4n1oVCCQ7tga1e2XybzOgH5XGZ9PDSzNM2J65kZf5ULB.','2026-11-04 21:47:02'),(19,'Simran Kaur','simran@company.com','9876500019',1,4,'1d9b45f3ce0d07d630d6bce73dbe460b90fc1bcbd4b9170800a253963dd4edc8','2026-11-04 21:47:02'),(20,'Nitin Arora','nitin@company.com','9876500020',1,5,'$2b$10$MeVBfIS7PGSm79fwpRLHMO4VGysbmtwvxWfGxICCsLVBcNAZQ3tU6','2026-11-04 21:47:02'),(21,'Test Employee','testemployee2026@example.com','9876543210',NULL,1,'$2b$10$0j2UuFyXsmOGTxOVH0gzv.7PPqk517kae73BC.nwN0Lq45TSgK.YW','2026-11-10 12:22:35'),(22,'Test Registration User','newtestuser2026@example.com','9876543210',1,1,'$2b$10$/cnDRrF37zeLK1OjrHvAuem.Xr9zxg5tM1tzvLbDfAEjPqswdUDja','2026-11-11 14:02:19');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `open_incidents`
--

/*!50001 DROP VIEW IF EXISTS `open_incidents`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `open_incidents` AS select `i`.`incident_id` AS `incident_id`,`i`.`ticket_number` AS `ticket_number`,`i`.`subject` AS `subject`,`u`.`name` AS `employee_name`,`p`.`priority_name` AS `priority_name`,`i`.`created_at` AS `created_at` from (((`incident` `i` join `user` `u` on((`i`.`user_id` = `u`.`user_id`))) join `priority` `p` on((`i`.`priority_id` = `p`.`priority_id`))) join `incident_status` `s` on((`i`.`status_id` = `s`.`status_id`))) where (`s`.`status_name` = 'Open') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `sla_monitoring`
--

/*!50001 DROP VIEW IF EXISTS `sla_monitoring`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `sla_monitoring` AS select `i`.`ticket_number` AS `ticket_number`,`i`.`subject` AS `subject`,`p`.`priority_name` AS `priority_name`,`s`.`status_name` AS `status_name`,`st`.`response_due_at` AS `response_due_at`,`st`.`resolution_due_at` AS `resolution_due_at`,`st`.`first_response_at` AS `first_response_at`,`st`.`resolved_at` AS `resolved_at`,`st`.`response_breached` AS `response_breached`,`st`.`resolution_breached` AS `resolution_breached` from (((`incident` `i` join `sla_tracking` `st` on((`i`.`incident_id` = `st`.`incident_id`))) join `priority` `p` on((`i`.`priority_id` = `p`.`priority_id`))) join `incident_status` `s` on((`i`.`status_id` = `s`.`status_id`))) */;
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

-- Dump completed on 2026-11-11 21:37:21

-- ADVANCED SQL QUERIES
-- Recovered from the uploaded MySQL Workbench SQL History export.
-- Includes recovered joins, subqueries, set operations, grouping, CTEs, window/report queries and EXPLAIN statements.

-- History entry #193; timestamp shown in export: 09:45:34
SELECT COUNT(*) AS total_incident_problems
FROM INCIDENT_PROBLEM;

-- History entry #194; timestamp shown in export: 09:46:16
SELECT
    i.ticket_number,
    i.subject,
    p.problem_title,
    p.root_cause
FROM INCIDENT_PROBLEM ip
JOIN INCIDENT i ON ip.incident_id = i.incident_id
JOIN PROBLEM p ON ip.problem_id = p.problem_id
ORDER BY i.ticket_number;

-- History entry #195; timestamp shown in export: 09:47:33
SELECT 'DEPARTMENT' AS table_name, COUNT(*) AS total FROM DEPARTMENT
UNION ALL SELECT 'ROLE', COUNT(*) FROM ROLE
UNION ALL SELECT 'USER', COUNT(*) FROM USER
UNION ALL SELECT 'SUPPORT_TEAM', COUNT(*) FROM SUPPORT_TEAM
UNION ALL SELECT 'TECHNICIAN', COUNT(*) FROM TECHNICIAN
UNION ALL SELECT 'INCIDENT_CATEGORY', COUNT(*) FROM INCIDENT_CATEGORY
UNION ALL SELECT 'PRIORITY', COUNT(*) FROM PRIORITY
UNION ALL SELECT 'INCIDENT_STATUS', COUNT(*) FROM INCIDENT_STATUS
UNION ALL SELECT 'INCIDENT', COUNT(*) FROM INCIDENT
UNION ALL SELECT 'INCIDENT_HISTORY', COUNT(*) FROM INCIDENT_HISTORY
UNION ALL SELECT 'SLA', COUNT(*) FROM SLA
UNION ALL SELECT 'SLA_TRACKING', COUNT(*) FROM SLA_TRACKING
UNION ALL SELECT 'ASSET', COUNT(*) FROM ASSET
UNION ALL SELECT 'SERVICE', COUNT(*) FROM SERVICE
UNION ALL SELECT 'PROBLEM', COUNT(*) FROM PROBLEM
UNION ALL SELECT 'INCIDENT_ASSET', COUNT(*) FROM INCIDENT_ASSET
UNION ALL SELECT 'INCIDENT_SERVICE', COUNT(*) FROM INCIDENT_SERVICE
UNION ALL SELECT 'INCIDENT_PROBLEM', COUNT(*) FROM INCIDENT_PROBLEM
UNION ALL SELECT 'ESCALATION', COUNT(*) FROM ESCALATION
UNION ALL SELECT 'RESOLUTION', COUNT(*) FROM RESOLUTION
UNION ALL SELECT 'FEEDBACK', COUNT(*) FROM FEEDBACK
UNION ALL SELECT 'AUDIT_LOG', COUNT(*) FROM AUDIT_LOG;

-- History entry #196; timestamp shown in export: 09:48:36
SELECT
    (SELECT COUNT(*) FROM DEPARTMENT) +
    (SELECT COUNT(*) FROM ROLE) +
    (SELECT COUNT(*) FROM USER) +
    (SELECT COUNT(*) FROM SUPPORT_TEAM) +
    (SELECT COUNT(*) FROM TECHNICIAN) +
    (SELECT COUNT(*) FROM INCIDENT_CATEGORY) +
    (SELECT COUNT(*) FROM PRIORITY) +
    (SELECT COUNT(*) FROM INCIDENT_STATUS) +
    (SELECT COUNT(*) FROM INCIDENT) +
    (SELECT COUNT(*) FROM INCIDENT_HISTORY) +
    (SELECT COUNT(*) FROM SLA) +
    (SELECT COUNT(*) FROM SLA_TRACKING) +
    (SELECT COUNT(*) FROM ASSET) +
    (SELECT COUNT(*) FROM SERVICE) +
    (SELECT COUNT(*) FROM PROBLEM) +
    (SELECT COUNT(*) FROM INCIDENT_ASSET) +
    (SELECT COUNT(*) FROM INCIDENT_SERVICE) +
    (SELECT COUNT(*) FROM INCIDENT_PROBLEM) +
    (SELECT COUNT(*) FROM ESCALATION) +
    (SELECT COUNT(*) FROM RESOLUTION) +
    (SELECT COUNT(*) FROM FEEDBACK) +
    (SELECT COUNT(*) FROM AUDIT_LOG)
AS total_project_records;

-- History entry #197; timestamp shown in export: 09:49:53
SELECT
    i.ticket_number,
    i.subject,
    u.name AS employee_name,
    d.department_name,
    p.priority_name,
    s.status_name,
    i.created_at
FROM INCIDENT i
INNER JOIN USER u
    ON i.user_id = u.user_id
INNER JOIN DEPARTMENT d
    ON u.department_id = d.department_id
INNER JOIN PRIORITY p
    ON i.priority_id = p.priority_id
INNER JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
ORDER BY i.created_at;

-- History entry #198; timestamp shown in export: 09:51:25
SELECT
    i.ticket_number,
    i.subject,
    u.name AS employee_name,
    t.technician_id,
    tech_user.name AS technician_name,
    s.status_name
FROM INCIDENT i
INNER JOIN USER u
    ON i.user_id = u.user_id
LEFT JOIN TECHNICIAN t
    ON i.assigned_technician_id = t.technician_id
LEFT JOIN USER tech_user
    ON t.user_id = tech_user.user_id
INNER JOIN INCIDENT_STATUS s
    ON i.status_id = s.status_id
ORDER BY i.incident_id;

-- History entry #199; timestamp shown in export: 09:52:14
SELECT
    ticket_number,
    subject,
    priority_id
FROM INCIDENT
WHERE priority_id > (
    SELECT AVG(priority_id)
    FROM INCIDENT
);

-- History entry #200; timestamp shown in export: 09:54:03
SELECT
    i.ticket_number,
    i.subject,
    c.category_name,
    p.priority_name
FROM INCIDENT i
JOIN INCIDENT_CATEGORY c
    ON i.category_id = c.category_id
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
WHERE i.priority_id > (
    SELECT AVG(i2.priority_id)
    FROM INCIDENT i2
    WHERE i2.category_id = i.category_id
);

-- History entry #201; timestamp shown in export: 09:54:44
SELECT
    d.department_name,
    COUNT(i.incident_id) AS total_incidents
FROM DEPARTMENT d
LEFT JOIN USER u
    ON d.department_id = u.department_id
LEFT JOIN INCIDENT i
    ON u.user_id = i.user_id
GROUP BY
    d.department_id,
    d.department_name
ORDER BY total_incidents DESC;

-- History entry #202; timestamp shown in export: 09:55:38
SELECT
    d.department_name,
    COUNT(i.incident_id) AS total_incidents
FROM DEPARTMENT d
JOIN USER u
    ON d.department_id = u.department_id
JOIN INCIDENT i
    ON u.user_id = i.user_id
GROUP BY
    d.department_id,
    d.department_name
HAVING COUNT(i.incident_id) > 4
ORDER BY total_incidents DESC;

-- History entry #205; timestamp shown in export: 09:56:50
SELECT
    p.priority_name,
    COUNT(i.incident_id) AS total_incidents,
    AVG(i.priority_id) AS average_priority_id,
    MIN(i.created_at) AS first_incident,
    MAX(i.created_at) AS latest_incident
FROM PRIORITY p
LEFT JOIN INCIDENT i
    ON p.priority_id = i.priority_id
GROUP BY
    p.priority_id,
    p.priority_name
ORDER BY p.priority_id;

-- History entry #206; timestamp shown in export: 09:57:29
SELECT
    i.ticket_number,
    i.subject,
    p.priority_name,
    CASE
        WHEN p.priority_name = 'Critical' THEN 'Immediate Attention'
        WHEN p.priority_name = 'High' THEN 'Urgent'
        WHEN p.priority_name = 'Medium' THEN 'Normal'
        WHEN p.priority_name = 'Low' THEN 'Low Attention'
        ELSE 'Unknown'
    END AS urgency_level
FROM INCIDENT i
JOIN PRIORITY p
    ON i.priority_id = p.priority_id
ORDER BY i.incident_id;

-- History entry #207; timestamp shown in export: 09:58:24
SELECT name, email
FROM USER
WHERE role_id = 1

UNION

SELECT u.name, u.email
FROM USER u
JOIN TECHNICIAN t
    ON u.user_id = t.user_id;

-- History entry #208; timestamp shown in export: 09:58:41
SELECT name, email
FROM USER
WHERE role_id = 1

UNION ALL

SELECT u.name, u.email
FROM USER u
JOIN TECHNICIAN t
    ON u.user_id = t.user_id;

-- History entry #209; timestamp shown in export: 10:00:19
SELECT
    u.name AS technician_name,
    COUNT(i.incident_id) AS total_incidents,
    RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS workload_rank
FROM TECHNICIAN t
JOIN USER u
    ON t.user_id = u.user_id
LEFT JOIN INCIDENT i
    ON t.technician_id = i.assigned_technician_id
GROUP BY
    t.technician_id,
    u.name;

-- History entry #211; timestamp shown in export: ~
SELECT
    u.name AS technician_name,
    COUNT(i.incident_id) AS total_incidents,

    RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS rank_position,

    DENSE_RANK() OVER (
        ORDER BY COUNT(i.incident_id) DESC
    ) AS dense_rank_position,

    ROW_NUMBER() OVER (
        ORDER BY COUNT(i.incident_id) DESC, u.name
    ) AS row_position

FROM TECHNICIAN t
JOIN USER u
    ON t.user_id = u.user_id
LEFT JOIN INCIDENT i
    ON t.technician_id = i.assigned_technician_id
GROUP BY
    t.technician_id,
    u.name;

-- History entry #212; timestamp shown in export: 10:05:56
WITH TechnicianWorkload AS (
    SELECT
        t.technician_id,
        u.name AS technician_name,
        COUNT(i.incident_id) AS total_incidents
    FROM TECHNICIAN t
    JOIN USER u
        ON t.user_id = u.user_id
    LEFT JOIN INCIDENT i
        ON t.technician_id = i.assigned_technician_id
    GROUP BY
        t.technician_id,
        u.name
)

SELECT *
FROM TechnicianWorkload
WHERE total_incidents > 5;

-- History entry #213; timestamp shown in export: 10:07:08
WITH SLAReport AS (
    SELECT
        i.incident_id,
        i.ticket_number,
        i.subject,
        p.priority_name,
        s.status_name,
        st.resolution_due_at
    FROM INCIDENT i
    JOIN SLA_TRACKING st
        ON i.incident_id = st.incident_id
    JOIN PRIORITY p
        ON i.priority_id = p.priority_id
    JOIN INCIDENT_STATUS s
        ON i.status_id = s.status_id
)

SELECT *
FROM SLAReport
WHERE resolution_due_at < NOW()
AND status_name NOT IN ('Resolved', 'Closed');

-- History entry #216; timestamp shown in export: 10:08:10
SELECT * FROM Open_Incidents;

-- History entry #217; timestamp shown in export: 10:08:26
SHOW FULL TABLES
WHERE TABLE_TYPE = 'VIEW';

-- History entry #220; timestamp shown in export: 10:09:57
SELECT * FROM SLA_Monitoring;

-- History entry #221; timestamp shown in export: 10:10:02
SELECT *
FROM SLA_Monitoring
WHERE response_breached = TRUE
   OR resolution_breached = TRUE;

-- History entry #225; timestamp shown in export: 10:11:49
SHOW INDEX FROM INCIDENT;

-- History entry #226; timestamp shown in export: 10:13:16
EXPLAIN
SELECT *
FROM INCIDENT
WHERE status_id = 1;

-- History entry #227; timestamp shown in export: 10:14:12
EXPLAIN
SELECT *
FROM INCIDENT
WHERE subject = 'Laptop overheating';
