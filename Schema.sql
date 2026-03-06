-- MySQL dump 10.13  Distrib 8.0.22, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: cafe
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `client_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` int DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bonus_balance` int DEFAULT '0',
  PRIMARY KEY (`client_id`),
  UNIQUE KEY `uq_client_phone` (`phone`),
  UNIQUE KEY `uq_client_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (1,'Anna',380111111,'anna@gmail.com',10),(2,'Olga',380222222,'olga@gmail.com',5),(3,'Maksym',380333333,'maks@gmail.com',0),(4,'Iryna',380444444,'iryna@gmail.com',15),(5,'Roman',380555555,'roman@gmail.com',20),(6,'Dmytro',380666666,'dmytro@gmail.com',0),(7,'Kateryna',380777777,'katya@gmail.com',8),(8,'Yulia',380888888,'yulia@gmail.com',3),(9,'Andrii',380999999,'andrii@gmail.com',12),(10,'Oksana',380123456,'oksana@gmail.com',6),(11,'Natalia',380555123,'nataliya@gmail.com',7),(12,'Viktor',380555456,'viktor@gmail.com',3),(13,'Sofiia',380555789,'sofia@gmail.com',9);
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish`
--

DROP TABLE IF EXISTS `dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish` (
  `ingredient_id` int NOT NULL,
  `order_id` int NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mass` int DEFAULT NULL,
  `recipe_id` int DEFAULT NULL,
  PRIMARY KEY (`ingredient_id`,`order_id`),
  KEY `fk_dish_order` (`order_id`),
  CONSTRAINT `fk_dish_ingredient` FOREIGN KEY (`ingredient_id`) REFERENCES `ingredient` (`ingredient_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_dish_order` FOREIGN KEY (`order_id`) REFERENCES `orderr` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_dish_mass` CHECK ((`mass` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish`
--

LOCK TABLES `dish` WRITE;
/*!40000 ALTER TABLE `dish` DISABLE KEYS */;
INSERT INTO `dish` VALUES (1,1,'ready',250,1),(2,2,'ready',200,2),(3,3,'cooking',300,3),(4,4,'ready',180,4),(5,5,'cooking',350,5),(6,6,'ready',220,6),(7,7,'ready',260,7),(8,8,'cooking',240,8),(9,9,'ready',210,9),(10,10,'ready',230,10);
/*!40000 ALTER TABLE `dish` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL,
  `position` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `salary` int DEFAULT NULL,
  `room_id` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  UNIQUE KEY `room_id` (`room_id`),
  CONSTRAINT `fk_employee_room` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_employee_salary` CHECK ((`salary` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Waiter','Ivanov',12000,1),(2,'Barista','Petrenko',13000,2),(3,'Chef','Koval',20000,3),(4,'Waiter','Shevchenko',12500,4),(5,'Manager','Melnyk',25000,5),(6,'Barista','Tkachenko',13500,6),(7,'Chef','Bondar',21000,7),(8,'Waiter','Savchenko',12000,8),(9,'Cleaner','Boyko',9000,9),(10,'Waiter','Kravchenko',12500,10),(11,'Waiter','Hrytsenko',12300,11),(12,'Barista','Marchenko',13200,12),(13,'Chef','Danyliuk',21500,13);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ingredient`
--

DROP TABLE IF EXISTS `ingredient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ingredient` (
  `ingredient_id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity_in_stock` int DEFAULT NULL,
  `unit` int DEFAULT NULL,
  PRIMARY KEY (`ingredient_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ingredient`
--

LOCK TABLES `ingredient` WRITE;
/*!40000 ALTER TABLE `ingredient` DISABLE KEYS */;
INSERT INTO `ingredient` VALUES (1,'Coffee Beans',50,1),(2,'Milk',100,1),(3,'Sugar',80,1),(4,'Chocolate',40,1),(5,'Flour',60,1),(6,'Butter',30,1),(7,'Eggs',90,1),(8,'Cream',35,1),(9,'Vanilla',20,1),(10,'Caramel',25,1),(11,'Honey',15,1),(12,'Cinnamon',10,1),(13,'Orange Syrup',18,1);
/*!40000 ALTER TABLE `ingredient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orderr`
--

DROP TABLE IF EXISTS `orderr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orderr` (
  `order_id` int NOT NULL,
  `employee_id` int DEFAULT NULL,
  `client_id` int DEFAULT NULL,
  `order_date` date NOT NULL,
  `total_amount` int DEFAULT NULL,
  `tip` int DEFAULT NULL,
  PRIMARY KEY (`order_id`),
  KEY `fk_orderr_employee` (`employee_id`),
  KEY `fk_orderr_client` (`client_id`),
  CONSTRAINT `fk_orderr_client` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_orderr_employee` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orderr`
--

LOCK TABLES `orderr` WRITE;
/*!40000 ALTER TABLE `orderr` DISABLE KEYS */;
INSERT INTO `orderr` VALUES (1,1,1,'2026-03-01',120,10),(2,2,2,'2026-03-01',150,15),(3,3,3,'2026-03-02',200,20),(4,4,4,'2026-03-02',170,10),(5,5,5,'2026-03-03',220,25),(6,6,6,'2026-03-03',140,10),(7,7,7,'2026-03-04',160,12),(8,8,8,'2026-03-04',180,15),(9,9,9,'2026-03-05',210,18),(10,10,10,'2026-03-05',190,14),(11,11,11,'2026-03-06',210,15),(12,12,12,'2026-03-06',180,10),(13,13,13,'2026-03-07',240,20);
/*!40000 ALTER TABLE `orderr` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL,
  `order_id` int DEFAULT NULL,
  `amount` int DEFAULT NULL,
  `payment_method` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_date` date DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `order_id` (`order_id`),
  CONSTRAINT `fk_payment_order` FOREIGN KEY (`order_id`) REFERENCES `orderr` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_payment_amount` CHECK ((`amount` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,120,'Card','2026-03-01'),(2,2,150,'Cash','2026-03-01'),(3,3,200,'Card','2026-03-02'),(4,4,170,'Card','2026-03-02'),(5,5,220,'Cash','2026-03-03'),(6,6,140,'Card','2026-03-03'),(7,7,160,'Cash','2026-03-04'),(8,8,180,'Card','2026-03-04'),(9,9,210,'Card','2026-03-05'),(10,10,190,'Cash','2026-03-05');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `room_id` int NOT NULL,
  `capacity` int DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_available` int DEFAULT '1',
  PRIMARY KEY (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,20,'Main Hall','Central hall',1),(2,15,'VIP Room','Private room',1),(3,10,'Small Room','Small tables area',1),(4,25,'Family Hall','Family seating',1),(5,8,'Corner Room','Quiet corner',1),(6,12,'Coffee Zone','Coffee tables',1),(7,18,'Window Area','Near windows',1),(8,14,'Garden Hall','Near garden',1),(9,16,'Bar Area','Near bar',1),(10,22,'Event Room','For events',1),(11,30,'Conference Hall','Large meeting hall',1),(12,12,'Terrace Area','Outdoor seating',1),(13,18,'Lounge Room','Comfortable sofas area',1);
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'cafe'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-06 13:30:15
