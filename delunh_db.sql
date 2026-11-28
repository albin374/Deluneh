-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: delunh_db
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
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `banners` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
INSERT INTO `banners` VALUES (2,'01M0M6JBM8SYJFNNPQFD1Y7TAN.jpg',NULL,1,1,'2026-08-22 02:01:30','2026-08-22 07:03:54'),(3,'banners/01M0M6VRS0K53W93MX3A87SRT5.webp',NULL,1,2,'2026-08-22 02:14:45','2026-08-22 02:15:26'),(4,'banners/01M0M6XR5EW6B4DE66JNKSN4EE.jpg',NULL,1,3,'2026-08-22 02:15:50','2026-08-22 02:15:50'),(5,'banners/01M0MQCCAG6H54745XWCC8HGF5.webp',NULL,1,4,'2026-08-22 07:03:26','2026-08-22 07:03:26');
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `best_sellers`
--

DROP TABLE IF EXISTS `best_sellers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `best_sellers` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `best_sellers_product_id_foreign` (`product_id`),
  CONSTRAINT `best_sellers_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `best_sellers`
--

LOCK TABLES `best_sellers` WRITE;
/*!40000 ALTER TABLE `best_sellers` DISABLE KEYS */;
INSERT INTO `best_sellers` VALUES (1,7,1,'2026-09-17 10:57:22','2026-09-17 10:57:22');
/*!40000 ALTER TABLE `best_sellers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blogs`
--

DROP TABLE IF EXISTS `blogs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `blogs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `heading` varchar(255) NOT NULL,
  `date` date DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `points` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`points`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blogs`
--

LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
INSERT INTO `blogs` VALUES (1,'Walking Towards Relief: Essential Footwear Features for Reducing Foot Pain.','2026-09-09','Foot pain is a common ailment that affects people of all ages and lifestyles. It can be an unwelcome companion that affects our daily lives, hindering mobility and diminishing overall well-being. The good news is that finding the right footwear can make a world of difference in reducing foot pain and providing the comfort your feet crave. Whether caused by an underlying foot condition, improper footwear, or extended periods of standing, finding the right shoes for reducing foot pain is crucial for your overall well-being. In this blog, we explore the best features of footwear designed to soothe and support your feet, allowing you to bid farewell to foot pain.','blog-images/01M22MPBASM3KVYHGC2WKWXRQJ.jpg','[{\"heading\":\"Excellent Arch Support\",\"description\":\"One of the key features to look for in footwear for reducing foot pain is proper arch support. Adequate arch support helps maintain the natural alignment of your foot, reducing strain on muscles and tendons. Look for shoes that offer adequate arch support, as it helps maintain the natural shape of your arches, reducing strain on foot muscles and ligaments. This feature isparticularly beneficial for individuals with flat feet or high arches. Whichever be the case, supportive shoes with well-cushioned arches can offer the comfort your feet need.\",\"image\":\"blog-points\\/01M22K926RAGD40CJS6YBES1TH.jpg\"}]','2026-09-09 02:36:47','2026-09-09 03:01:31'),(2,'Walking on Clouds: The Importance of Cushioning in Footwear',NULL,'The right footwear is not just a matter of fashion; it is a crucial element that can significantly impact your foot health, overall comfort, and even your overall health. Among the essential features, proper cushioning takes centrestage. Often overlooked, cushioned footwear plays a vital role in foot health, overall well-being, and comfort. That\'s the magic of proper cushioning in footwear. In this blog, we will explore the significance of softness and proper cushioning in footwear, how it affects foot health, overall comfort, and why investing in soft, supportive shoes is a step towards reducing foot pain and towards a happier you.','blog-images/01M22SC6YJ7P4DC312BW0XC90B.webp','[{\"heading\":\" Protecting Your Feet from Impact:\",\"description\":\"Every step you take sends shock waves through your feet and legs, impacting your joints and muscles. Adequate cushioning in footwear acts as a shock absorber, reducing the impact of each step and protecting your joints, thereby reducing foot and joint pain. This is especially beneficial durin high-impact activities like running or jumping, as it helps minimize the stress on your knees, ankles, lower back, and hips, ultimately alleviating foot pain and improving overall musculoskeletal health.\",\"image\":\"blog-points\\/01M22SC6Z9KHCQDATEZNJ1JA1P.webp\"}]','2026-09-09 04:23:22','2026-09-09 04:23:22');
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('laravel_cache_livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6','i:1;',1795710193),('laravel_cache_livewire-rate-limiter:16d36dff9abd246c67dfac3e63b993a169af77e6:timer','i:1795710193;',1795710193);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_items`
--

DROP TABLE IF EXISTS `cart_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cart_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `cart_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `quantity` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cart_items_cart_id_foreign` (`cart_id`),
  KEY `cart_items_product_id_foreign` (`product_id`),
  CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_items`
--

LOCK TABLES `cart_items` WRITE;
/*!40000 ALTER TABLE `cart_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `carts`
--

DROP TABLE IF EXISTS `carts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `carts` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `carts_user_id_foreign` (`user_id`),
  CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `carts`
--

LOCK TABLES `carts` WRITE;
/*!40000 ALTER TABLE `carts` DISABLE KEYS */;
/*!40000 ALTER TABLE `carts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `parent_id` bigint(20) unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`),
  KEY `categories_parent_id_foreign` (`parent_id`),
  CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (19,'Men','men',NULL,1,1,'2026-08-19 23:23:39','2026-08-19 23:23:39'),(20,'woman ','woman ',NULL,1,2,'2026-08-19 23:24:22','2026-08-19 23:24:22'),(21,'kids','kids',NULL,1,3,'2026-08-19 23:24:44','2026-08-19 23:24:44'),(22,'Clothing','clothing',19,1,1,'2026-08-19 23:25:13','2026-08-19 23:25:13'),(25,'Clothing','clothing woman',20,1,1,'2026-08-19 23:28:01','2026-08-19 23:28:01'),(26,'Footwear','Footwear woman',20,1,2,'2026-08-20 22:21:29','2026-08-20 22:21:29'),(27,'Footwear','Footwear Men',19,1,2,'2026-08-20 22:22:21','2026-08-20 22:22:21'),(28,'Bags','men Bags',19,1,3,'2026-08-20 22:37:38','2026-08-20 22:37:38'),(29,'Bags','bags woman',20,1,3,'2026-08-20 22:38:18','2026-08-20 22:38:18'),(30,'Clothing','kids clothing',21,1,1,'2026-08-20 22:38:51','2026-08-20 22:38:51'),(31,'Footwear','kids Footwear',21,1,2,'2026-08-20 22:39:25','2026-08-20 22:39:25'),(33,'Bags','kids bags',21,1,3,'2026-08-20 22:40:26','2026-08-20 22:40:26'),(34,'T-shirts','T-shirts Men',22,1,1,'2026-08-21 01:15:00','2026-08-21 01:15:22'),(35,'Casual Shirts ','Casual Shirts  Men',22,1,2,'2026-08-21 01:16:08','2026-08-21 01:16:08'),(36,'Formal shirts ','Formal shirts ',22,1,3,'2026-08-21 01:45:22','2026-08-21 01:45:22'),(37,'jackets ','jackets ',22,1,4,'2026-08-22 23:29:58','2026-08-22 23:29:58'),(39,'Casual Shoes','Casual Shoes',22,1,2,'2026-08-23 00:11:10','2026-08-23 00:11:10'),(41,'Classic Walk Shoes','Classic Walk Shoes',27,1,3,'2026-08-23 00:17:16','2026-08-23 00:17:16'),(42,'Tops','Tops',25,1,1,'2026-08-23 11:56:54','2026-08-23 11:56:54'),(43,'Party Wear','Party Wear',25,1,2,'2026-08-23 11:57:44','2026-08-23 11:57:44'),(44,'Office Wear','Office Wear',25,1,3,'2026-08-23 11:58:19','2026-08-23 11:58:19'),(45,'Skirts','Skirts',25,1,4,'2026-08-23 11:58:59','2026-08-23 11:58:59'),(46,'Casual Wear','Casual Wear',25,1,4,'2026-08-23 11:59:35','2026-08-23 11:59:35'),(47,'Mom Jeans','Mom Jeans',25,1,5,'2026-08-23 12:00:12','2026-08-23 12:00:12'),(48,'Nightwear','Nightwear',25,0,5,'2026-08-23 12:01:19','2026-08-23 12:01:19'),(49,'Backpacks','men-backpacks',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(50,'Laptop Bags','men-laptop-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(51,'Office Bags','men-office-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(52,'Messenger Bags','men-messenger-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(53,'Sling Bags','men-sling-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(54,'Crossbody Bags','men-crossbody-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(55,'Shoulder Bags','men-shoulder-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(56,'Travel Bags','men-travel-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(57,'Duffel Bags','men-duffel-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(58,'Gym Bags','men-gym-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(59,'Waist Bags','men-waist-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(60,'Chest Bags','men-chest-bags',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(61,'Briefcases','men-briefcases',28,1,0,'2026-08-27 06:36:00','2026-08-27 06:36:00'),(76,'Casual Shoes','men-casual-shoes',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(77,'Formal Shoes','men-formal-shoes',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(78,'Sneakers','men-sneakers',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(79,'Sports Shoes','men-sports-shoes',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(80,'Running Shoes','men-running-shoes',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(81,'Walking Shoes','men-walking-shoes',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(82,'Loafers','men-loafers',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(83,'Moccasins','men-moccasins',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(84,'Boots','men-boots',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(85,'Chelsea Boots','men-chelsea-boots',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(86,'Ankle Boots','men-ankle-boots',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(87,'Chukka Boots','men-chukka-boots',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(88,'Sandals','men-sandals',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(89,'Slippers','men-slippers',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(90,'Flip-Flops','men-flip-flops',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(91,'Slides','men-slides',27,1,0,'2026-08-27 06:43:27','2026-08-27 06:43:27'),(92,'Heels','women-heels',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(93,'High Heels','women-high-heels',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(94,'Block Heels','women-block-heels',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(95,'Stiletto Heels','women-stiletto-heels',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(96,'Wedges','women-wedges',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(97,'Kitten Heels','women-kitten-heels',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(98,'Pumps','women-pumps',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(99,'Flats','women-flats',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(100,'Ballet Flats','women-ballet-flats',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(101,'Loafers','women-loafers',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(102,'Sneakers','women-sneakers',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(103,'Casual Shoes','women-casual-shoes',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(104,'Sports Shoes','women-sports-shoes',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(105,'Running Shoes','women-running-shoes',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(106,'Walking Shoes','women-walking-shoes',26,1,0,'2026-08-27 06:46:51','2026-08-27 06:46:51'),(107,'Handbags','women-handbags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(108,'Shoulder Bags','women-shoulder-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(109,'Tote Bags','women-tote-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(110,'Crossbody Bags','women-crossbody-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(111,'Sling Bags','women-sling-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(112,'Clutch Bags','women-clutch-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(113,'Mini Bags','women-mini-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(114,'Satchel Bags','women-satchel-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(115,'Hobo Bags','women-hobo-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(116,'Bucket Bags','women-bucket-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(117,'Laptop Bags','women-laptop-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(118,'Backpacks','women-backpacks',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(119,'Travel Bags','women-travel-bags',29,1,0,'2026-08-27 06:49:06','2026-08-27 06:49:06'),(120,'Men Baggy Fit Jeans','Men Baggy Fit Jeans',22,1,6,'2026-08-28 06:20:24','2026-08-28 06:20:24'),(121,'Women Relaxed Shirts','Women Relaxed Shirts',25,1,7,'2026-08-28 06:34:22','2026-08-28 06:34:22'),(122,'accessories','accessories',NULL,1,4,'2026-08-28 06:59:59','2026-08-28 06:59:59'),(123,'men Accessories','men Accessories',122,1,1,'2026-08-28 07:16:32','2026-08-28 07:16:32'),(124,'woman Accessories','woman Accessories',122,1,2,'2026-08-28 07:17:19','2026-08-28 07:17:19'),(125,'kids Accessories','kids Accessories',122,1,3,'2026-08-28 07:17:51','2026-08-28 07:17:51'),(126,'Plus Size','plus-size',NULL,1,0,'2026-09-09 06:31:00','2026-09-09 06:31:00'),(127,'Women Clothing','plus-size-women-clothing',126,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(128,'T-Shirts','plus-size-women-tshirts',127,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(129,'Pants','plus-size-women-pants',127,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(130,'Women Footwear','plus-size-women-footwear',126,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(131,'Men Clothing','plus-size-men-clothing',126,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(132,'Men Footwear','plus-size-men-footwear',126,1,0,'2026-09-09 06:48:25','2026-09-09 06:48:25'),(133,'Mobile Covers','mobile-covers',NULL,1,0,'2026-09-17 11:10:35','2026-09-17 11:10:35'),(134,'iphone','iphone',133,1,1,'2026-09-17 22:33:18','2026-09-17 22:33:18'),(135,'Wallets','wallets',NULL,1,0,'2026-09-17 23:21:32','2026-09-17 23:21:32');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `contact_messages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `enquiry_type` varchar(255) NOT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_messages_user_id_foreign` (`user_id`),
  CONSTRAINT `contact_messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
INSERT INTO `contact_messages` VALUES (1,'albin','alosiousalbin91@gmail.com','delivery_person','2',NULL,NULL,'2026-09-17 10:37:59','2026-09-17 10:37:59',1);
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faq_categories`
--

DROP TABLE IF EXISTS `faq_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faq_categories` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_highlighted` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faq_categories`
--

LOCK TABLES `faq_categories` WRITE;
/*!40000 ALTER TABLE `faq_categories` DISABLE KEYS */;
INSERT INTO `faq_categories` VALUES (1,'ORDERS & PAYMENT',1,0,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(2,'SHIPPING & TRACKING',2,0,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(3,'RETURNS, EXCHANGE & REFUND',3,0,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(4,'EXCLUSIVE MEMBERSHIP',4,1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(5,'MISCELLANEOUS',5,0,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(6,'SALE TERMS & CONDITIONS',6,0,1,'2026-11-26 12:08:13','2026-11-26 12:08:13');
/*!40000 ALTER TABLE `faq_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faqs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `faq_category_id` bigint(20) unsigned NOT NULL,
  `question` text NOT NULL,
  `answer` longtext NOT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `faqs_faq_category_id_foreign` (`faq_category_id`),
  CONSTRAINT `faqs_faq_category_id_foreign` FOREIGN KEY (`faq_category_id`) REFERENCES `faq_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faqs`
--

LOCK TABLES `faqs` WRITE;
/*!40000 ALTER TABLE `faqs` DISABLE KEYS */;
INSERT INTO `faqs` VALUES (1,1,'What do I do in cases of failed delivery?','<p>Incases of delivery attempt failed by courier partners, you will receive communications for next steps basis which we&#039;ll reattempt the delivery</p>',1,1,'2026-11-26 12:08:13','2026-11-26 12:25:10'),(2,1,'Why was my account blocked or restricted?','<ul>\n\n	<li>Your account may be restricted from placing orders if the returns (including refusing deliveries) exceed the threshold. The system automatically identifies such cases and applies restrictions based on our returns and order policy.</li>\n\n	<li>These measures help us maintain a fair and reliable shopping experience for all customers</li>\n\n</ul>',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(3,1,'Hyperlocal Orders','<ul>\n\n	<li>Hyperlocal orders can only be placed online and cannot be collected directly from stores.</li>\n\n	<li>Hyperlocal orders are processed for same-day delivery when placed before 5:00 PM. Orders placed after 5:00 PM are delivered on the next day.</li>\n\n	<li>Hyperlocal orders cannot be cancelled once placed.</li>\n\n	<li>The regular return and exchange policy applies to Hyperlocal orders.</li>\n\n	<li>Returns and exchanges for Hyperlocal orders will be processed within the regular return/exchange timelines, and not the Hyperlocal delivery timeline.</li>\n\n	<li>The Hyperlocal delivery fee is non-refundable in case of a return or exchange.</li>\n\n</ul>',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(4,1,'How do I use my TSS Money?','<ul>\n\n	<li>You can check how much TSS Money you have in your account once you login. Select My Account and click on &lsquo;TSS Money&rsquo; from the list. You will be able to see Available Balance, Total Purchases and Usage History.</li>\n\n	<li>To use available balance, once you have added your products to cart and clicked on the cart icon to go to the checkout page, you will see your order details.</li>\n\n	<li>Below that will be an option to apply codes for discounts. Tick the &#39;Use TSS Money&#39; box. Once you&rsquo;re done, proceed to checkout, confirm your shipping address, and select the desired payment method to confirm your order by clicking &lsquo;Place Order&rsquo;.</li>\n\n	<li>There is no minimum or maximum usage limit on TSS Money.</li>\n\n	<li>TSS Money can be clubbed with gift vouchers and discount codes.</li>\n\n	<li>TSS Money is applicable on products on offer/sale.</li>\n\n</ul>',4,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(5,1,'Can I place an order on Cash On Delivery?','<p>Yes, you can place an order using Cash On Delivery. Maximum COD amount allowed is 4k.</p>',5,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(6,1,'Do I have to have an account to place an order at The Souled Store?','<p>Yes, you need to sign up on our website/app to place an orders.</p>',6,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(7,1,'Can I ship the products to an address that is different from my billing address?','<p>Yes, you can do that. Please check the address while placing an order.</p>',7,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(8,1,'Can I order a product that is Out of Stock?','<p>No, that won&#39;t be possible. However, you can add your email address in the &quot;Notify me&quot; section. As soon as the product is back in stock you will receive the communication.</p>',8,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(9,1,'Can I leave items in my shopping bag for future purchase?','<p>Yes, you can put them in your wishlist for future purchases.</p>',9,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(10,1,'Can I buy multiple products in a single order?','<p>Yes, you can buy multiple products in a single order.</p>',10,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(11,1,'Why is my order not showing?','<p>This could be because of a technical error. Please share this with us over email - <a href=\"mailto:connect@thesouledstore.com\">connect@thesouledstore.com</a>.</p>',11,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(12,1,'How do I use my TSS Points?','<ul>\n\n	<li>You can check how many TSS Points you have in your account once you login. Select My Account and click on &lsquo;TSS Points&rsquo; from the list. You will be able to see Current Active Points, Total Purchases, Usage History and Expired Points.</li>\n\n	<li>To use TSS Points once you have added your products to cart and clicked on the cart icon to go to the checkout page, you will see your order details.</li>\n\n	<li>Below that will be an option to apply codes for discounts. Tick the &#39;Use TSS Points&#39; box. Once you&rsquo;re done, proceed to checkout, confirm your shipping address, and select the desired payment method to confirm your order by clicking &lsquo;Place Order&rsquo;.</li>\n\n	<li>A Maximum 10% of cart value can be paid using TSS Points.</li>\n\n	<li>TSS Points cannot be clubbed with a discount code/offer.</li>\n\n	<li>Any TSS points used would not be reinstated in case you return a product/order.</li>\n\n	<li>TSS Points are not applicable on products on offer/sale.</li>\n\n	<li>TSS Points are subject to expiry. To check the expiry date, visit your account details. Once expired, the points will lapse automatically and cannot be credited back.</li>\n\n</ul>',12,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(13,1,'How to place an order?','<p>To place your order, follow these steps :</p>\n\n\n\n<ul>\n\n	<li>Browse through our wide range of products until you find something you like. After you&rsquo;ve chosen what you want, select the relevant size, if applicable. You can check out our size chart for reference.</li>\n\n	<li>Once you&rsquo;re done, click the &lsquo;Add To Cart&rsquo; button.</li>\n\n	<li>After you have added all the products, click on the cart icon on the top right. You can either choose to continue shopping or confirm the order and click &lsquo;Checkout&rsquo;.</li>\n\n	<li>From there, you can either login to your existing The Souled Store account or simply continue as a &#39;New User&#39; and create one.</li>\n\n	<li>Once you&rsquo;re done, proceed to checkout, confirm your shipping address, and select the desired payment method to confirm your order by clicking &lsquo;Place Order&rsquo;.</li>\n\n</ul>',13,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(14,1,'How do I know if my order was placed successfully?','<ul>\n\n	<li>Once you successfully place your order, you will receive a confirmation email &amp; SMS/Whatsapp with details of your order and your order ID.</li>\n\n	<li>You&rsquo;ll receive another email &amp; SMS/ Whatsapp once your order is shipped out. All you have to do then is, sit back, relax, and wait for your awesome product(s) to arrive!</li>\n\n</ul>',14,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(15,1,'How do I check the status of my order?','<ul>\n\n	<li>To find out when your order is arriving, you need to first log in to your account. Click on the Menu bar on your left hand side of the screen.</li>\n\n	<li>Click on My Orders to see the status of your current order (as well as your order history). You can also simply click on the product from the Order ID to check your order status.</li>\n\n	<li>After your order has been successfully placed, you will immediately receive a confirmation and order details via email, Whatsapp, and SMS. Once your products have been shipped, you will be notified again via email, SMS, and Whatsapp.</li>\n\n	<li>In case there is any unusual event or complication that leads to a delay in shipping your order, you will immediately receive an update from our end with reasons and the revised shipping and delivery timelines.</li>\n\n	<li>If there are any other issues/ delays that come up, or you need the order to be delivered urgently, write to us at&nbsp;<a href=\"mailto:connect@thesouledstore.com\">connect@thesouledstore.com</a>, we will see what we can do to help.</li>\n\n</ul>',15,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(16,1,'Is there any additional charge for Cash On Delivery (COD) orders?','<p>We have a COD charge of Rs. 29/-. This is subject to change.</p>',16,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(17,1,'Why can&rsquo;t I see the Cash On Delivery (COD) option?','<ul>\n\n	<li>If the Cash On Delivery (COD) option is not showing, it&rsquo;s because this facility is unavailable for your postal code. You can either pay by Debit Card, Credit Card, or Net Banking, or you can get the products delivered to an alternate address (where COD is available).</li>\n\n	<li>Your account may be restricted from placing orders on COD (Cash on Delivery) if the returns (including refusing deliveries) exceeds the threshold. The system automatically identifies such cases and applies restrictions based on our returns and order policy.These measures help us maintain a fair and reliable shopping experience for all customers.</li>\n\n	<li>You can continue to explore other available payment options when placing an order</li>\n\n</ul>',17,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(18,1,'I wish to add few more products in my order. Will it be possible?','<p>&nbsp;</p>\n\n\n\n<p>Once you have confirmed the order and we have accepted it, you cannot add any more products to your order. You will have to place a fresh order for the other products.</p>',18,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(19,1,'How can I get my order delivered faster?','<ul>\n\n	<li>\n\n	<p>We currently offer expedited delivery for a&nbsp;few&nbsp;select pin codes and products&nbsp;either through&nbsp;<strong>Same Day Delivery</strong>&nbsp;or&nbsp;<strong>Next Day Delivery</strong><strong>&nbsp;at a nominal cost of&nbsp;</strong><strong>₹29</strong>. You can check&nbsp;the&nbsp;eligibility at checkout&nbsp;page.</p>\n\n\n\n	<p>&nbsp;</p>\n\n	</li>\n\n</ul>',19,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(20,1,'How do I cancel the order I have placed?&nbsp;','<ul>\n\n	<li>Tap on the &ldquo;My Orders&rdquo; section under the main menu of your App/Website and then select the order you want to cancel. The &#39;Cancel&#39; option will only be available till the order is processed.&nbsp;If you are facing an issue, please email us at&nbsp;<a href=\"mailto:connect@thesouledstore.com\">connect@thesouledstore.com</a>&nbsp;and we will sort it for you.</li>\n\n</ul>',20,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(21,1,'What should I do if my payment fails?','<p>In case there is a failure in payment, please retry and keep the following things in mind:</p>\n\n\n\n<ul>\n\n	<li>Please confirm if the information you&rsquo;ve provided is correct i.e. account details, billing address, and password (for Net Banking); and that your internet connection wasn&rsquo;t disrupted during the process.</li>\n\n	<li>If your account has been debited even after a payment failure, it is normally rolled back to your bank account within 10 business days. For any further clarification, you can email us at&nbsp;<a href=\"mailto:connect@thesouledstore.com\">connect@thesouledstore.com</a>.</li>\n\n</ul>',21,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(22,2,'Can I modify the shipping address of my order before it has been shipped?','<p>Sorry, that is not possible at the moment as the system would have already passed the mobile number and address to our warehouse to pack and ship your product. That said, we never say never! You can always cancel the order before it has been packed and can place a new order. Don&#39;t worry, there are no cancellation charges.</p>',1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(23,2,'How long will it take for my order to be delivered?','<ul>\n\n	<li>Orders in India, once shipped, are typically delivered in 1-4 business days in metros, and 4-7 business days for the rest of India. Delivery time may vary depending upon the shipping address and other factors (public holidays, extreme weather conditions, etc.).</li>\n\n</ul>',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(24,2,'When will my products on pre-order be shipped?','<p>We ship pre-order products on the date given in the product description, as far as possible. However, there may be a slight delay in shipping in case of an unforeseen surge in demand or any similar issue. Rest assured, our customer experience team will keep you updated on the status of your order.</p>',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(25,2,'Are there any additional shipping charges?','<p>Members enjoy free shipping on all orders, for Non- Members a&nbsp;shipping charge of ₹50 is payable on orders below ₹499.</p>',4,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(26,2,'How do I track my order?','<p>You can track your order once it has been dispatched from our warehouse. An email, SMS, and Whatsapp notification will be sent with a link. You can also track it from your account on the website by Selecting &lsquo;Orders&rsquo; from the top right corner and then clicking on &#39;Track Order&#39; for the respective Order ID.</p>',5,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(27,2,'What if my order is undelivered?','<p>For prepaid orders, if our courier partners are unable to deliver the product and they send it back to us, we will initiate a refund as TSS Money to your The Souled Store account which will reflect within 24-48 hours of initiation.</p>',6,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(28,2,'Does TSS have any physical stores?','<p>Yes, we are present offline as well, check the stores available around you- <a href=\"https://www.thesouledstore.com/stores-near-me\">https://www.thesouledstore.com/stores-near-me</a></p>',7,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(29,2,'How can I track my Return Status?','<p>You, can go to &quot;My Orders&quot; page and check the status of your return on the product you wish to.</p>',8,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(30,2,'Are there any cancellation charges?','<p>No, there won&#39;t be any cancelation charges.</p>',9,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(31,2,'What is the estimated delivery time?','<p>Orders in India, once shipped, are typically delivered in 1-4 business days in metros, and 4-7 business days for the rest of India. Delivery time may vary depending upon the shipping address and other factors (public holidays, extreme weather conditions, etc.)</p>',10,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(32,2,'What if my order shows delivered but I&#39;ve not received it?','<p>If your package shows as delivered but you haven&rsquo;t received it yet, don&rsquo;t worry &mdash; we&rsquo;re here to help! Just reach out to us at <strong>connect@thesouledstore.com</strong> or call us on <strong>022-68493328</strong>, and our team will look into it right away.</p>\n\n\n\n<p><br />\n\n<strong>A quick note:</strong></p>\n\n\n\n<ul>\n\n	<li>To make sure we can assist you effectively, please report any such issue <strong>within 3 days of the delivery date</strong></li>\n\n	<li>After this window, we may not be able to raise a dispute with the courier on your behalf.</li>\n\n</ul>',11,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(33,3,'What are the terms of the exchange policy?','<ul>\n\n	<li>You can apply for an exchange for your order within 30 days after an order has been delivered. We have a reverse pick-up facility for most pin codes.</li>\n\n	<li>Exchanges can only be done for the same products in a different size. It cannot be exchanged for another design in the same product category or against any other product across our website/app.</li>\n\n	<li>If you wish to exchange products from a combo pack, the whole pack will have to be sent back to us. Partial returns aren&rsquo;t accepted. If there is a manufacturing issue, or if you have any other queries regarding this, you can email us at &nbsp;<a href=\"mailto:connect@thesouledstore.com\">connect@thesouledstore.com</a>.</li>\n\n	<li>Gift wrapping charges are non-refundable and we will not be able to gift wrap any exchanges requested.</li>\n\n	<li>To maintain strict hygiene standards of our products, we do not accept exchanges on several product categories, including but not limited to masks, boxers, shorts, sweat-activated t-shirts, and socks. The Souled Store may, at its discretion and without prior notice, change the products or categories to which this policy would apply.</li>\n\n</ul>',1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(34,3,'How do I create a exchange request?','<p>To exchange your order, you will need to log in to your account and follow the steps:</p>\n\n\n\n<ul>\n\n	<li>Go to &#39;Orders&#39;</li>\n\n	<li>Click on the exchange button next to the product you want to send us back. Select the reason for exchange from the dropdown and select the replacement size you wish to receive in exchange. Stock will be subject to availability.</li>\n\n	<li>Select the mode of return as Reverse Pickup and drop or Self Ship.</li>\n\n	<li>In case your pin-code is unserviceable for a reverse pick-up, you will be prompted to change the address and pin-code or to select the Self Ship option.</li>\n\n	<li>Click on the acknowledgment box and submit your exchange request.</li>\n\n	<li>Your replacement order will be shipped once the original order is successfully collected, and the tracking details will be shared with you accordingly.</li>\n\n	<li>In case your pin-code is non-serviceable for the reverse pick-up facility, we request you to self-ship the product to us. We will credit 100 TSS Money to your account in place of the shipping costs and once the original order is received, the replacement will be shipped out for you.</li>\n\n</ul>',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(35,3,'I have created a exchange request. When will the product be picked up?','<ul>\n\n	<li>Once we receive this request, someone from the courier partner&#39;s team will arrive at the address for a pickup within 2 business days. Please ensure the product(s) and the tags are intact on the product(s) for it to be accepted by the courier company.</li>\n\n</ul>',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(36,3,'When will I get my exchanged product delivered?','<ul>\n\n	<li>Your exchange product will be shipped from our warehouse after the returned product has been picked from your end. Orders in India, once shipped, are typically delivered in 1-4 business days in metros, and 4-7 business days for the rest of India. Delivery time may vary depending upon the shipping address and other factors (public holidays, extreme weather conditions, etc.).</li>\n\n</ul>',4,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(37,3,'What are the terms of the Return Policy?','<ul>\n\n	<li>You can return their order within 30 days after an order has been delivered. We have a reverse pick-up facility for most pin codes. For pin codes that are non-serviceable by our courier partners against the reverse pick-up policy, you will have to self-ship the product(s).</li>\n\n	<li>\n\n	<p>You can also return or exchange products at any of our nearest stores. You can visit this link to check the stores available near your location.&nbsp;https://www.thesouledstore.com/stores-near-me</p>\n\n	</li>\n\n	<li>\n\n	<p>In the interest of hygiene, we may refuse returns where it&#39;s obvious that the item has been worn, washed, or soiled. Defective products need not be sent back to us unless confirmed by the Customer Experience Team. If you have received a defective product, send us images at connect@thesouledstore.com and we will get back to you. Once confirmed by the Customer Experience Team the refund will be provided either into your bank account or as TSS Money as per your convenience.</p>\n\n	</li>\n\n	<li>If you have to return anything from a combo pack, the whole pack will have to be returned. There will not be any partial returns accepted. If there is a manufacturing issue, or if you have any other queries regarding this, you can contact us on the number or email us at connect@thesouledstore.com.</li>\n\n	<li>Gift cards/ vouchers are non-refundable.</li>\n\n	<li>Gift wrapping charges will not be refunded if goods are returned. Also, we will not be able to gift wrap any replacements you have asked for.</li>\n\n	<li>To maintain strict hygiene standards of our products, we do not accept returns on several product categories, including but not limited to masks, boxers, shorts, caps,sweat-activated t-shirts, and socks. The Souled Store may, at its discretion and without prior notice, change the products or categories to which this policy would apply.</li>\n\n</ul>',5,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(38,3,'How do I create a return request?','<p>To return your order, you will need to log in to your account and follow the steps:</p>\n\n\n\n<ul>\n\n	<li>Go to &#39;Orders&#39;</li>\n\n	<li>Click on the return button next to the product you want to return.</li>\n\n	<li>Select the reason for return from the dropdown.</li>\n\n	<li>Select the mode of return as reverse pick up or self shipping.</li>\n\n	<li>In case your pin-code is serviceable for a reverse pick-up, kindly confirm the address and contact number.</li>\n\n	<li>Click on the acknowledgment box and submit your return request.</li>\n\n	<li>In case your pin-code is non-serviceable for the reverse pick-up facility, we request you to self-ship the product to us. We will credit 100 TSS Money to your account in place of the shipping costs.</li>\n\n</ul>',6,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(39,3,'I have created a return request. When will the product be picked up?','<p>Once we receive this request, someone from the courier partner&#39;s team will arrive at the address to pick up your product within 3 business days. Once your product has been picked up, your refund will be initiated in your preferred mode within 24-48 hours. Once initiated, it will take around 7 days to reflect in your account.</p>',7,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(40,3,'Where should I self-ship the returns?','<ul>\n\n	<li><span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">In case your pin code is non-serviceable for a reverse pick-up, you&rsquo;ll have to courier the product(s) to the following address:&nbsp;</span></span><br />\n\n	<span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">K-Square Logistics Park,</span></span><br />\n\n	<span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">Prakhhyat Land Developers Private Ltd Warehouse,&nbsp;</span></span><br />\n\n	<span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">Building No. 13A, Near Padgha Toll Naka,</span></span><br />\n\n	<span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">On Mumbai -Nashik Highway,</span></span><br />\n\n	<span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">Bhiwandi,&nbsp;Maharashtra &ndash; 4211011</span></span></li>\n\n	<li><span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">When you send it, please ensure that the items are packed securely to avoid any loss or damage during transit. Remember, all items must be in unused condition with original tags attached and packaging intact.Here&rsquo;s a little perk: Once we receive the product(s) within 24 hours, we&rsquo;ll credit the entire amount of the self-ship courier charge to your TSS Money! Plus, you&rsquo;ll earn 100 TSS points for your next purchase as a thank-you for using the self-ship process.</span></span></li>\n\n	<li><span style=\"font-size:11px\"><span style=\"font-family:Aptos,sans-serif\">PLEASE NOTE: We request that you do not use The Professional Couriers for self-return as they are not reliable and the package will not be accepted at the warehouse. Please make sure your courier costs do not exceed the amount stipulated above. We recommend using &lsquo;Speed Post&rsquo; as your courier service. Speed Post is a Government of India-owned entity and has the most widely distributed postal network in India.</span></span></li>\n\n</ul>',8,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(41,3,'My product has been picked up but I have not got my refund yet.','<p>If it has been 24-48 hours since the order has been picked by our courier partner and if the refund isn&#39;t reflected as TSS money, please email us at connect@thesouledstore.com and we will sort it out for you.</p>\n\n\n\n<p>&nbsp;</p>\n\n\n\n<p>&nbsp;</p>\n\n\n\n<p>&nbsp;</p>',9,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(42,3,'The product I want to return was bought on discount. Will I get refunded the full amount?','<ul>\n\n	<li>No. You will only receive the exact amount paid for the product.</li>\n\n</ul>',10,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(43,3,'In case I return the products, will the COD/Shipping/Gifting charges be credited back?','<ul>\n\n	<li>No. These are charges applicable each time an order is placed and are non-refundable.</li>\n\n</ul>',11,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(44,3,'Is there a convenience fee to get a refund?','<p>There is no Return Fee for Members.<br />\n\nFor Non Members,&nbsp;there is a charge of just Rs. 20/- per product applicable to receive refund either in the original source of payment, bank account&nbsp;or TSS money.&nbsp;</p>',12,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(45,4,'Is the fee all inclusive?','<p>The annual/monthly introductory offer of Rs. 299/199 is excl. GST. The Souled Store may revise this annual/monthly fee at any time, without prior intimation. However, such a price change will not affect anyone who has already purchased the membership.</p>',1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(46,4,'How long do these benefits last? Are there any benefts other than the ones mentioned?','<p>It depends on the plan you have purchased, you can check the validity under &quot;My Profile&quot; section under membership tab</p>',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(47,4,'What happens if I want to cancel my membership mid-way?','<p>The Exclusive membership is non-refundable and non-transferable. Your annual/monthly membership may be canceled by The Souled Store in case of misuse or for any other reason, at the sole discretion of The Souled Store. In the event of cancellation, your membership fee will be refunded on a pro-rata basis.</p>',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(48,4,'Can I club the Exclusive discount with other offers?','<p>Yes, you can club offers specifically available for the member.</p>',4,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(49,4,'What happens if I want to cancel my membership mid-way?','<p>The Exclusive membership is non-refundable and non-transferable. Your annual/ monthly membership may be cancelled by The Souled Store in case of misuse or for any other reason, at the sole discretion of The Souled Store. In the event of cancellation, your membership fee will be refunded on a pro-rata basis.</p>',5,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(50,5,'Contest','<p>What are the standard terms and conditions applicable to contests run by The Souled Store?</p>\n\n\n\n<p><br />\n\nYou can find the standard terms and conditions for our contests here.Here is the link- https://www.thesouledstore.com/contest-terms-and-conditions</p>',1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(51,5,'Sale price','<p>The product I want to return was bought at discount. Will I get refunded the full amount?</p>\n\n\n\n<p><br />\n\nNo. You will only receive the exact amount paid for the product.</p>',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(52,5,'Try the product','<p>There is no try-and-buy option available for the website/app purchases. However, to make sure you pick the right size, we have a size chart with measurements on our product pages. You can also visit any of our retail stores if they are present in your city. For any queries, please write to us at connect@thesouledstore.com.</p>',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(53,5,'Will I automatically receive marketing emails from you after registration?','<p>You will automatically get subscribed to our marketing emails and SMSs after registering with us. In case you do not want to receive these, you can click on the unsubscribe link in the email.</p>',4,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(54,5,'Are gift certificates refundable?','<p>Gift certificates are non-refundable.</p>',5,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(55,5,'No Refund Policy','<ul>\n\n	<li>All purchases made during&nbsp;<strong>festival sales, promotional events, or pop-up stalls</strong>&nbsp;are strictly&nbsp;<strong>non-refundable</strong>.</li>\n\n	<li>This policy applies to both&nbsp;<strong>online and offline purchases</strong>&nbsp;made during such events.</li>\n\n</ul>',6,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(56,5,'Exchange Policy (Case-by-Case Basis)','<ul>\n\n	<li>Exchanges may be allowed&nbsp;<strong>only in exceptional cases</strong>&nbsp;and at the sole discretion of The Souled Store.</li>\n\n	<li>Requests for exchange must be made within&nbsp;<strong>48 hours</strong>&nbsp;of purchase by contacting our customer support team.</li>\n\n	<li>The product must be in&nbsp;<strong>unused, original condition</strong>, with&nbsp;<strong>tags intact and proof of purchase provided</strong>.</li>\n\n	<li>If approved, exchanges will be subject to stock availability and may only be processed for&nbsp;<strong>size replacement or store credit</strong>, not a different product</li>\n\n</ul>',7,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(57,5,'&nbsp;Price Variations','<ul>\n\n	<li>Prices during festival sales may differ from those on our website or retail stores due to exclusive promotions.&nbsp;<strong>No price adjustments</strong>&nbsp;will be made for differences in pricing across different sales channels.</li>\n\n</ul>',8,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(58,6,'Sale starts on 00:00 on 29th November and ends on 2nd&nbsp;December, 23:59','',1,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(59,6,'COD will not be applicable on certain pincodes*','',2,1,'2026-11-26 12:08:13','2026-11-26 12:08:13'),(60,6,'Sale active both online and offline for the defined period','',3,1,'2026-11-26 12:08:13','2026-11-26 12:08:13');
/*!40000 ALTER TABLE `faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `home_sections`
--

DROP TABLE IF EXISTS `home_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `home_sections` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `show_title` tinyint(1) DEFAULT 1,
  `identifier` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`content`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `product_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`product_ids`)),
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `advanced_images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`advanced_images`)),
  `videos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`videos`)),
  `layout_style` varchar(255) NOT NULL DEFAULT 'grid_4',
  `enable_carousel` tinyint(1) NOT NULL DEFAULT 0,
  `enable_auto_carousel` tinyint(1) NOT NULL DEFAULT 0,
  `zoom_out_image` tinyint(1) NOT NULL DEFAULT 0,
  `is_banner` tinyint(1) NOT NULL DEFAULT 0,
  `banner_sentences` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`banner_sentences`)),
  `has_explore_all` tinyint(1) DEFAULT 0,
  `explore_all_link` varchar(255) DEFAULT NULL,
  `is_timer` tinyint(1) DEFAULT 0,
  `timer_end_date` datetime DEFAULT NULL,
  `category_ids` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`category_ids`)),
  PRIMARY KEY (`id`),
  UNIQUE KEY `home_sections_identifier_unique` (`identifier`)
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `home_sections`
--

LOCK TABLES `home_sections` WRITE;
/*!40000 ALTER TABLE `home_sections` DISABLE KEYS */;
INSERT INTO `home_sections` VALUES (1,'New Arrivals',1,'New Arrivals',NULL,NULL,1,'[30,33,31,32,34]',1,'2026-08-22 07:52:45','2026-08-28 06:23:49',NULL,NULL,NULL,'grid_4',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(2,'DL CATEGORIES',1,'DL CATEGORIES',NULL,NULL,1,'[]',2,'2026-08-24 03:14:14','2026-08-27 01:02:45','[\"01M0SF24MMP2FP4X4PB9W9N1JA.webp\",\"01M0SF24MNWYZPJFZ70TTCMCDA.webp\",\"01M0SF24MPPJCMG8A9HXY6BMRQ.webp\",\"01M0SF24MQG66948PRJE1RP39N.webp\",\"01M0SF24MQG66948PRJE1RP39P.webp\",\"01M0SF24MRZ64W4CYERVMJQ8J5.webp\",\"01M0SF24MS9BKP0204HZE33FC2.webp\",\"01M0SG0HBEF9F9DFH1QC3DP0VR.webp\"]',NULL,NULL,'grid_4',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(3,'SHOP BY FANDOM',1,'SHOP BY FANDOM',NULL,NULL,1,'[]',4,'2026-08-24 05:27:36','2026-08-27 01:02:45','[\"01M0SPPAK96WJ5PJANFE6CP2HK.webp\",\"01M0SPPAKDCY6KDXAQHP1QWM4H.webp\",\"01M0SPPAKF10KRB5JW93RC9G0C.webp\",\"01M0SPPAKHRGDVT5PCWS7P0VWJ.webp\",\"01M0SPPAKMXQ3ZF147EZE6KBFN.webp\",\"01M0SPPAKNGBY1CWDQS85A86C5.webp\"]',NULL,NULL,'slider_3_zoomed',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(4,'HOMEGROWN INDIAN BRAND',1,'HOMEGROWN INDIAN BRAND',NULL,NULL,1,NULL,3,'2026-08-24 07:42:35','2026-08-27 01:02:45',NULL,NULL,NULL,'grid_4',0,0,0,1,NULL,0,NULL,0,NULL,NULL),(5,'SHOP BY FANDOM',1,'SHOP BY FANDOM2',NULL,NULL,1,'[]',6,'2026-08-24 08:16:18','2026-08-27 01:02:45','[\"01M0T0B7AN3KDWVZBWYY36WEVG.webp\",\"01M0T0B7AQNAGJ5BKRM5AQPZ7R.webp\",\"01M0T0B7ASKE91NMPE5T9WW2VD.webp\",\"01M0T0B7ATRKTCMTF28BNEXCHP.webp\",\"01M0T0B7AWERT3RTZZSNWZNZ34.webp\",\"01M0T0B7AZCV79S2T3F04M520P.webp\"]',NULL,NULL,'slider_6',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(6,'FEATURED PRODUCTS',1,'FEATURED PRODUCTS',NULL,NULL,1,'[]',5,'2026-08-25 07:15:35','2026-08-27 01:02:45','[\"01M0WF8RMCXTEPP7PTA0QJG8AZ.webp\",\"01M0WF8RN6ZGWRJVC305RNX2KA.webp\",\"01M0WF8RN9KFKHRTMVEMARJJB1.webp\",\"01M0WF8RNFCEZ0VYSHW2PJNRN7.webp\"]',NULL,NULL,'grid_4',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(7,'NEWLY LAUNCHED',1,'NEWLY LAUNCHED',NULL,NULL,1,'[]',7,'2026-08-25 07:56:34','2026-08-27 01:02:45','[]',NULL,'[{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/lBtvd2EYBeNJjhVL7VqYnnamiEmNW7FIzo3Ooh2y.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/erhWknKJC8nOXn0698wxGDKlRVOmWVc3eDyuZilP.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/lBtvd2EYBeNJjhVL7VqYnnamiEmNW7FIzo3Ooh2y.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/erhWknKJC8nOXn0698wxGDKlRVOmWVc3eDyuZilP.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/lBtvd2EYBeNJjhVL7VqYnnamiEmNW7FIzo3Ooh2y.mp4\"}]','grid_5',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(8,'SHOP BY FANDOM',1,'SHOP BY FANDOM3',NULL,NULL,1,NULL,8,'2026-08-25 09:17:09','2026-08-27 01:02:45','[\"01M0WPDZ9D0F67W0WS0S04GWFP.webp\",\"01M0WPDZABGMZM5C3VQ6K1KKVQ.webp\",\"01M0WPDZADK021CS8D0WHSX394.webp\",\"01M0WPDZAGDNG8J77PS2RW2DBJ.webp\"]',NULL,NULL,'grid_4',1,0,1,0,NULL,1,NULL,0,NULL,NULL),(9,'CATEGORIES',1,'CATEGORIES',NULL,NULL,1,NULL,9,'2026-08-26 05:59:12','2026-08-27 01:02:45','[\"01M0YX9KWD7QF13GWR602GM8AF.webp\",\"01M0YX9KX7RFD18J3GV9CZFH7M.webp\",\"01M0YX9KX9SSRM7QDF17MM0N07.webp\",\"01M0YX9KXEHPY10MB92K80HT60.webp\",\"01M0YX9KXQ189PKEKD1Y5Q3658.webp\",\"01M0YX9KXS7Z2N2QH7GJ1XXKT5.webp\",\"01M0YX9KXWTTDQ7ZWS8DJKS8SP.webp\",\"01M0YX9KY18JM1E3EPPCSQGXBJ.webp\",\"01M0YX9KYMY8K908SGD7QG4V0Q.avif\",\"01M0YY9DS5ER642KSHQGQQ66R8.webp\"]','[{\"image\":\"01M0YZETJMH119TB6VCPR4Y7HB.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"FORMAL SHIRT\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETJRQEPBVE54NJ8TV1NX.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SHORTS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETJTRD6KFBT7W0QQKK2Y.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"OVERSIZED T-SHIRTS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETJW75R12YBKZHY3A7VD.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SNEAKERS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETJX4HC0D6PQ8GJHM0KB.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"T-SHIRTS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETK29FSG84HSTF8VP379.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SKIRTS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETK7RX70KXDTGDBX1GGB.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SNEAKERS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETKB3DCFQHG0B0Z1Z147.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"JACKETS\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETKDSJXR4E3EZWBV1C6N.webp\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SHOES\",\"title_color\":\"#ffffff\"},{\"image\":\"01M0YZETKKDQ47NKYTMAKGH8G8.avif\",\"subtitle\":\"NEW COLLECTION\",\"subtitle_color\":\"#ffff00\",\"title\":\"SKIRTS\",\"title_color\":\"#ffffff\"}]',NULL,'grid_10',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(10,'SHOP YOUR SIZE',1,'SHOP YOUR SIZE',NULL,NULL,1,NULL,10,'2026-08-26 07:22:16','2026-08-27 01:02:45','[\"01M0Z21Q3ZSQ953YXZF6Q3VG7X.webp\"]',NULL,NULL,'single_image',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(11,'ICONIC SUPIMA TEES ARE BACK',1,'ICONIC SUPIMA TEES ARE BACK',NULL,NULL,1,NULL,11,'2026-08-26 07:41:18','2026-08-27 01:02:45','[\"01M0Z34JPZR63RG026R9KMCN36.webp\",\"01M0Z34JQ1CKJKWTEG9V6S5WRH.webp\",\"01M0Z34JQ2R4BMZ4T9464KWHK3.webp\",\"01M0Z34JQ7WP6CVSEHW6EKD0Q4.webp\",\"01M0Z34JQA56V6DBDZD3DKT58V.webp\",\"01M0Z34JQBTKYHZYY3YK7X5CS9.webp\"]',NULL,NULL,'grid_6_no_gap',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(12,'HOT PICKS:OVERSIZED T-SHIRTS AT RS.499',1,'HOT PICKS:OVERSIZED T-SHIRTS AT RS.499',NULL,NULL,1,'[28,29,24,7,22]',12,'2026-08-26 08:17:01','2026-08-27 01:02:45',NULL,NULL,NULL,'grid_5',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(13,'MEMBERSHIP PERKS',1,'MEMBERSHIP PERKS',NULL,NULL,1,NULL,13,'2026-08-26 08:52:23','2026-08-27 01:02:45','[\"01M0Z76R0RDJDQBF9N3YEVM8Y6.webp\",\"01M0Z76R0TSYP0VEMAK3G6KR1Q.webp\",\"01M0Z76R0WHMPBWD5MVA7FNGS5.webp\",\"01M0Z76R118D9WZS06NHMGX2EP.webp\",\"01M0Z76R13CC1051CSF8M46KVV.webp\",\"01M0Z76R170RXJZNYA8SS3A96H.webp\"]',NULL,NULL,'slider_6',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(14,'🎉 BIG SALE ENDS IN',1,'BIG SALE ENDS IN',NULL,NULL,1,NULL,14,'2026-08-26 09:08:47','2026-08-27 01:02:45',NULL,NULL,NULL,'grid_4',0,0,0,0,NULL,0,NULL,1,'2026-08-29 22:10:09',NULL),(15,'Offer imge',0,'offer imge',NULL,NULL,1,NULL,15,'2026-08-26 12:58:44','2026-08-27 01:02:45','[\"01M0ZN9TP1HBXT77EC5A8SC2XS.webp\"]',NULL,NULL,'single_image',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(16,'LATEST COLLECTION',1,'LATEST COLLECTION',NULL,NULL,1,NULL,16,'2026-08-26 13:11:45','2026-08-27 01:02:45','[\"01M0ZP1N61FHS235T7V57GMHZE.jpg\",\"01M0ZP8AYZQPWXGJ7XFYDF9XR6.jpg\",\"01M0ZP8AZ5MQ5K8VYS3DX6Q7SX.jpg\",\"01M0ZP8AZ836MQF2S2WK31HVRE.jpg\"]',NULL,NULL,'grid_4',1,0,1,0,NULL,0,NULL,0,NULL,NULL),(17,'MARKDOWNS',1,'MARKDOWNS',NULL,NULL,1,NULL,17,'2026-08-26 22:30:35','2026-08-27 01:02:45','[\"01M10P0WWAYA6HQ2TWAADDBJ9V.webp\",\"01M10P0WWH8SW7BREHEYTYYA3T.webp\",\"01M10P0WWK6F7Y1WHZXE9HYR2Q.webp\",\"01M10P0WWPB7Y7EJCWKVRFT9P3.webp\"]',NULL,NULL,'grid_4',1,1,1,0,NULL,0,NULL,0,NULL,NULL),(18,'HOMEGROWN INDIAN BRAND',1,'HOMEGROWN INDIAN BRAND2',NULL,NULL,1,NULL,18,'2026-08-26 22:43:22','2026-08-27 01:02:45',NULL,NULL,NULL,'grid_4',0,0,0,1,NULL,0,NULL,0,NULL,NULL),(19,'SEASONAL MUST HAVES',1,'SEASONAL MUST HAVES',NULL,NULL,1,NULL,19,'2026-08-26 22:48:11','2026-08-27 01:02:45','[\"01M10Q1415V747K0SNT1Q5KB7W.webp\",\"01M10Q141D20ZN8RXEAAJZFN1D.webp\",\"01M10Q141MZA1VE5PK53Z55T4Z.webp\",\"01M10Q141S0KVGF06WNGQ8VZW7.webp\",\"01M10Q1421FNFNA3CHY02H27VQ.avif\",\"01M10Q142AEEQHQ0DNY8P2R45B.avif\",\"01M10Q142BXC2BYTYY3WH4NBT6.webp\",\"01M10Q142DXM7QKAG3YKERMS1R.jpg\"]',NULL,NULL,'grid_4',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(20,'HOMEGROWN INDIAN BRAND',1,'HOMEGROWN INDIAN BRAND3',NULL,NULL,1,NULL,20,'2026-08-26 23:27:26','2026-08-27 01:02:45',NULL,NULL,NULL,'grid_4',0,0,0,1,NULL,0,NULL,0,NULL,NULL),(21,'SHARP DRESSING',1,'SHARP DRESSING',NULL,NULL,1,NULL,21,'2026-08-26 23:37:05','2026-08-27 01:02:45','[\"01M10STNBNQ6TEKGSHMRCB62S7.webp\",\"01M10STNBRT94P8NGJRYDVK8A8.webp\",\"01M10STNBTGNH4EYNBB463FRR9.webp\",\"01M10STNBXQJ5XACRBXHHCS7FD.webp\",\"01M10STNC05K0P6F2VGQP0VN93.webp\"]',NULL,NULL,'grid_4',1,0,1,0,NULL,0,NULL,0,NULL,NULL),(22,'DENIM TAKEOVER',1,'DENIM TAKEOVER',NULL,NULL,1,NULL,23,'2026-08-26 23:55:26','2026-08-27 01:02:45','[\"01M10TW8K831CXHR69A1G1QVAY.webp\",\"01M10TW8KEMZTJM9JA9SQ4MP8T.webp\"]',NULL,NULL,'grid_2',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(23,'CATEGORIES',1,'CATEGORIES2',NULL,NULL,1,NULL,22,'2026-08-27 00:51:37','2026-08-27 01:02:45','[\"01M10Y356JHHKKTFQ5VN2PVD1H.webp\",\"01M10Y356PAF4MWQ4G2BSHG33T.webp\",\"01M10Y356QE31KTH5GZRTPZM9Y.webp\",\"01M10Y356S3D6ZZJ765Z5TKW4Q.webp\",\"01M10Y35701EBQ315V3YRKFYMH.webp\",\"01M10Y35752J8B31VPCHHDKGEV.webp\",\"01M10Y3578NWFH08XJXBG8T5YP.webp\",\"01M10Y357ABNZVKJSAJ4Y3EDS4.webp\",\"01M10Y357GE9Y2HEQPB3S20MZ9.webp\",\"01M10Y357REMK11QM7RRSCJVWY.webp\",\"01M10YAB7S1YB8EZTVBNT1HZRK.webp\",\"01M10YPGVNS51SJ3Z6PM7Y27JJ.png\"]',NULL,NULL,'grid_4',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(24,'TRENDING NOW',1,'TRENDING NOW',NULL,NULL,1,NULL,24,'2026-08-27 01:04:58','2026-08-27 01:05:46',NULL,NULL,'[{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/XxxdiHknNMSPjUj0h7CVbn9uRmT6grs2IhwO31Nr.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/udG7fuDRh0MgfYly7J8GMsyebucR3GalSce7cGG2.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/BOpbn3INagK7qg4qXISUEryL901ER0E0HmbqfKu5.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/lBtvd2EYBeNJjhVL7VqYnnamiEmNW7FIzo3Ooh2y.mp4\"},{\"upload\":null,\"link\":\"https:\\/\\/happenstance.com\\/storage\\/media\\/qxqz7h6ur9LJjapNvuNAiKPouRwCb0QgJyJIHUNi.mp4\"}]','grid_5',0,0,0,0,NULL,0,NULL,0,NULL,NULL),(25,'DENIM MAKEOVER',1,'DENIM MAKEOVER',NULL,NULL,1,NULL,25,'2026-08-27 01:15:58','2026-08-27 01:20:03','[\"01M10ZFQER4F2JCF1D7MQVJEV5.webp\",\"01M10ZFQETB8698XTG52RMA34E.webp\",\"01M10ZFQEXAQ27KPK2SQQ92ETT.webp\",\"01M10ZFQEY1KBE2V0DYXHSHP1X.webp\"]',NULL,NULL,'grid_4',1,0,1,0,NULL,0,NULL,0,NULL,NULL),(26,'WHY CHOOSE US?',1,'WHY CHOOSE US?',NULL,NULL,1,NULL,26,'2026-08-27 01:30:41','2026-08-27 01:31:43','[\"01M110ANKYRT7YS1Y7J6PM94F6.webp\"]',NULL,NULL,'single_image',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(27,'TOP 6 PICKS OF THE WEEK',1,'TOP 6 PICKS OF THE WEEK',NULL,NULL,1,NULL,27,'2026-08-27 01:38:24','2026-08-27 01:39:51','[\"01M110RSWY37PN1J7GM9KTZGJ2.webp\",\"01M110RSX0JA2X987DX0Q08F06.webp\",\"01M110RSX2CS8BPBEA9DE9S37P.webp\",\"01M110RSX3FJK6Z07RD17BC2DC.webp\",\"01M110RSX72RMQ0DSRAY2CM0DT.webp\",\"01M110RSXFWZ3JVMB693BHEQJ7.webp\"]',NULL,NULL,'grid_4',1,1,1,0,NULL,0,NULL,0,NULL,NULL),(28,'TRICK AND TREAT!',1,'TRICK AND TREAT!',NULL,NULL,1,NULL,28,'2026-08-27 01:43:03','2026-08-27 02:07:01','[\"01M1111AAJF4ZMY23P4C0R02KP.webp\",\"01M112D6X2SEAD3QB8548HEGAN.png\",\"01M112D6X51MGWY5832K86A13C.png\",\"01M112D6X9WQEHZK7XFRCC89WN.png\"]',NULL,NULL,'grid_4',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(30,'product section',0,'product section',NULL,NULL,1,NULL,29,'2026-08-27 03:31:34','2026-08-27 03:34:22',NULL,NULL,NULL,'product_filter',0,0,0,0,NULL,0,NULL,0,NULL,'[22,26,29,34,36]'),(31,'Section 6a8ffdff7b785',0,'section-6a8ffdff7b798',NULL,NULL,1,NULL,30,'2026-08-27 03:36:07','2026-08-27 03:45:45','[\"01M117GBG7BJGCB9G31KYJMP5F.jpg\",\"01M117GBGA2N71GT0R8RR8HGZV.jpg\"]',NULL,NULL,'grid_2',0,1,1,0,NULL,0,NULL,0,NULL,NULL),(32,'TRENDING NOW',1,'TRENDING NOW2',NULL,NULL,1,NULL,31,'2026-08-27 03:53:57','2026-08-27 03:55:29','[\"01M118H0H9T9QHK0FB5HZXEK63.webp\",\"01M118H0HCKDZ5J2SDJ2784CZ1.webp\",\"01M118H0HDH8V3YVN9HNJ5HKX3.webp\",\"01M118H0HFVEZVMK7F4203YSTA.webp\",\"01M118H0JC3R4801KNXKQ23BVM.webp\",\"01M118H0JDAT84C8HZDQR5SKSW.webp\"]',NULL,NULL,'grid_4',1,0,0,0,NULL,0,NULL,0,NULL,NULL),(33,'COMMUNITY VOICE',1,'COMMUNITY VOICE',NULL,NULL,1,NULL,32,'2026-08-27 03:58:01','2026-08-27 03:58:01','[\"01M118RENEP5KXP13RYADWMSGV.webp\",\"01M118RENGEHH0E23J13QCP484.webp\",\"01M118RENJJC370T0W20M00QVJ.webp\",\"01M118RENN0Q5N1HY0CCTGY6CA.webp\",\"01M118RENSA1M78RZQ0BRFXHG5.webp\"]',NULL,NULL,'grid_4',1,1,1,0,NULL,0,NULL,0,NULL,NULL),(34,'FEATURED GRID IMGS',1,'FEATURED GRID IMGS',NULL,NULL,1,NULL,33,'2026-08-27 04:06:17','2026-08-27 04:07:18','[\"01M1197JN3WR5XZBEZQQJZS060.webp\",\"01M1197JN5GWPQPRQSCB7XB6BA.webp\",\"01M1197JN74P30G7JZ6048VTW6.webp\",\"01M1197JNBWH57R16WQE2H07MX.webp\",\"01M1197JNDYX0A55ZCY53SBPCV.webp\",\"01M1197JNEGMBT6NJET7XVH5XB.webp\",\"01M1197JNGEJ85CJEZMG3543G8.webp\",\"01M1197JNJX2Q8BS90A0TZTDJS.webp\",\"01M1197JNM5MG9XXF162TQGN7N.webp\",\"01M1197JNW8TTH261T0K7FW085.webp\",\"01M1197JP0JXS6BR3Y3VPTRVDM.webp\",\"01M1199EX7261BD6HC760Z6DB6.webp\"]',NULL,NULL,'grid_6_no_gap',0,0,1,0,NULL,0,NULL,0,NULL,NULL),(35,'UP TO 30 % OFF',1,'UP TO 30 % OFF',NULL,NULL,1,NULL,34,'2026-08-27 05:46:14','2026-08-27 06:16:27',NULL,NULL,NULL,'grid_4',0,0,0,1,'[{\"sentence\":\"sale UP TO 30 % OFF\"},{\"sentence\":\"sale  UP TO 60 % OFF\"},{\"sentence\":\" Sale UP TO 50 % OFF\"}]',0,NULL,0,NULL,NULL);
/*!40000 ALTER TABLE `home_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mark_down_banners`
--

DROP TABLE IF EXISTS `mark_down_banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mark_down_banners` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `orientation` varchar(255) NOT NULL DEFAULT 'horizontal',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mark_down_banners`
--

LOCK TABLES `mark_down_banners` WRITE;
/*!40000 ALTER TABLE `mark_down_banners` DISABLE KEYS */;
INSERT INTO `mark_down_banners` VALUES (1,'01M14S0RSD33HS7M07N3BZJWSH.png',NULL,1,1,'2026-08-28 12:39:54','2026-08-28 12:39:54','horizontal'),(2,'01M14SP2W7DTRHJFPPD5WBYZTW.png',NULL,1,2,'2026-08-28 12:51:32','2026-08-28 12:51:32','horizontal'),(4,'01M14T1ZCAG135S2S6Z3EQ7WPT.png',NULL,1,3,'2026-08-28 12:58:02','2026-08-28 12:58:09','horizontal');
/*!40000 ALTER TABLE `mark_down_banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2025_05_28_090706_create_personal_access_tokens_table',1),(5,'2026_07_11_125818_create_categories_table',1),(6,'2026_07_11_125819_create_products_table',1),(7,'2026_07_11_125824_create_home_sections_table',1),(8,'2026_07_11_125838_create_orders_table',1),(9,'2026_07_11_125841_create_order_items_table',1),(10,'2026_07_11_125846_create_carts_table',1),(11,'2026_07_11_125849_create_cart_items_table',1),(12,'2026_08_17_150436_add_user_details_to_users_table',2),(13,'2026_08_18_103441_remove_image_from_categories_table',3),(14,'2026_08_19_123659_add_sizes_to_products_table',4),(15,'2026_08_20_000000_add_sort_order_to_categories_table',5),(16,'2026_08_22_125500_add_type_and_content_to_home_sections_table',6),(17,'2026_08_22_072127_create_banners_table',7),(18,'2026_08_22_124402_add_product_ids_to_home_sections_table',8),(19,'2026_08_22_133919_add_details_to_products_table',9),(20,'2026_08_24_083107_add_images_to_home_sections_table',10),(21,'2026_08_24_110644_add_layout_style_to_home_sections_table',11),(22,'2026_08_24_122940_add_is_banner_to_home_sections_table',12),(23,'2026_08_25_131100_add_videos_to_home_sections_table',13),(24,'2026_08_26_160550_add_enable_carousel_to_home_sections_table',14),(25,'2026_08_27_040339_add_enable_auto_carousel_to_home_sections_table',15),(26,'2026_08_27_051147_add_zoom_out_image_to_home_sections_table',16),(27,'2026_08_27_085528_add_category_ids_to_home_sections_table',17),(28,'2026_08_28_175658_create_mark_down_banners_table',18),(29,'2026_08_28_182343_add_orientation_to_mark_down_banners_table',19),(30,'2026_08_28_183549_create_site_notifications_table',20),(31,'2026_08_28_192312_add_shipping_details_to_orders_table',21),(32,'2026_09_09_075143_create_blogs_table',22),(33,'2026_09_09_082809_add_image_to_blogs_table',23),(34,'2026_09_17_120841_create_official_merch_images_table',24),(35,'2026_09_17_124833_alter_official_merch_images_table',25),(36,'2026_09_17_154902_create_contact_messages_table',26),(37,'2026_09_17_160709_add_user_id_to_contact_messages_table',27),(38,'2026_09_17_161946_create_best_sellers_table',28),(40,'2026_11_26_000001_create_faq_categories_table',29),(41,'2026_11_26_000002_create_faqs_table',30),(42,'2026_11_26_000003_add_sale_fields_to_site_notifications_table',31);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `official_merch_images`
--

DROP TABLE IF EXISTS `official_merch_images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `official_merch_images` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `link` varchar(255) DEFAULT NULL,
  `style` varchar(255) NOT NULL DEFAULT 'banner',
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `official_merch_images`
--

LOCK TABLES `official_merch_images` WRITE;
/*!40000 ALTER TABLE `official_merch_images` DISABLE KEYS */;
INSERT INTO `official_merch_images` VALUES (3,'[\"official-merch-images\\/01M2QPVPKKMXF47Y7NKMQZK9Q4.jpg\",\"official-merch-images\\/01M2QPVPKNT9KHFQHCQWX5NJB6.jpg\",\"official-merch-images\\/01M2QPVPKQWY7SZ3WQ2V42A0ZR.webp\"]',NULL,'carousel',3,1,'2026-09-17 07:23:27','2026-09-17 07:23:27'),(4,'[\"official-merch-images\\/01M2QWVG0KGF9FD8C2R29WKVNZ.webp\"]',NULL,'banner',1,1,'2026-09-17 09:08:12','2026-09-17 09:08:12');
/*!40000 ALTER TABLE `official_merch_images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `order_items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,27,1,799.00,'2026-08-28 13:58:37','2026-08-28 13:58:37'),(2,2,33,1,700.00,'2026-08-28 14:12:10','2026-08-28 14:12:10'),(3,3,32,2,500.00,'2026-09-18 04:49:19','2026-09-18 04:49:19');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `session_id` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `payment_method` varchar(255) DEFAULT NULL,
  `shipping_name` varchar(255) DEFAULT NULL,
  `shipping_phone` varchar(255) DEFAULT NULL,
  `shipping_address` text DEFAULT NULL,
  `shipping_pincode` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`),
  CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'VvjJXPFTqykpqI8x7li8BoUoMnmmQh1el3sxKUkS',799.00,'Processing','COD','Albin Alosious','8590301089','peruvanthanam kerala,india','685532','2026-08-28 13:58:37','2026-08-28 14:22:41'),(2,1,'VvjJXPFTqykpqI8x7li8BoUoMnmmQh1el3sxKUkS',700.00,'pending','COD','Albin Alosious','08590301089','peruvanthanam kerala,india','685532','2026-08-28 14:12:10','2026-08-28 14:12:10'),(3,1,'sgGvfhvEikDK5xHcDnzQXOuqNXtoWnhwBdST8sjm',1000.00,'pending','COD','Albin Alosious','08590301089','peruvanthanam kerala,india','685532','2026-09-18 04:49:19','2026-09-18 04:49:19');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `color` varchar(255) DEFAULT NULL,
  `discount_price` decimal(10,2) DEFAULT NULL,
  `category_id` bigint(20) unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `sizes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sizes`)),
  `material_care` varchar(255) DEFAULT NULL,
  `country_of_origin` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_slug_unique` (`slug`),
  KEY `products_category_id_foreign` (`category_id`),
  CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (7,'Classic Cotton T-Shirt','Classic Cotton T-Shirt','Classic Cotton T-Shirt',600.00,NULL,579.00,22,1,'[\"products\\/01M0H8CVK611YVWNQ69YTXDYHK.webp\"]','2026-08-20 22:43:50','2026-08-20 22:43:50','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,NULL),(8,'Classic Casual Sneakers','Classic Casual Sneakers',NULL,1000.00,NULL,999.00,27,1,'[\"products\\/01M0H9BQJV0D8AG8HEHPA4YB2R.jpg\"]','2026-08-20 23:00:42','2026-08-20 23:00:42','[6,8,10,12,11,9,7]',NULL,NULL),(9,'Urban Travel Backpack','Urban Travel Backpack',NULL,2000.00,NULL,1499.00,28,1,'[\"products\\/01M0H9GJ99XWQKCRV8MT9QWRCS.jpg\"]','2026-08-20 23:03:20','2026-08-20 23:03:20','[]',NULL,NULL),(10,'Floral Printed Churidar','Floral Printed Churidar',NULL,1500.00,NULL,999.00,25,1,'[\"products\\/01M0HAPYAHV8XPV1R5QZ55R0FY.jpg\"]','2026-08-20 23:24:18','2026-08-20 23:24:18','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,NULL),(11,'Elegant Cotton Kurti','Elegant Cotton Kurti',NULL,999.00,NULL,799.00,25,1,'[\"products\\/01M0HARJHJCMMR2A7140PN84FW.jpg\"]','2026-08-20 23:25:11','2026-08-20 23:25:11','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,NULL),(12,'Elegant Block Heels','Elegant Block Heels',NULL,999.00,NULL,799.00,26,1,'[\"products\\/01M0HAYXH4FVZ1XX509646073F.jpg\"]','2026-08-20 23:28:39','2026-08-20 23:28:39','[6,7,9,8,10,11,12]',NULL,NULL),(13,'Women’s Casual Sneakers','Women’s Casual Sneakers',NULL,1000.00,NULL,221.00,26,1,'[\"products\\/01M0HB1NSEG60TER4CDDZGHPRD.jpg\"]','2026-08-20 23:30:09','2026-08-20 23:30:09','[6,8,10,12,11,9,7]',NULL,NULL),(14,'Elegant Leather Handbag','Elegant Leather Handbag',NULL,799.00,NULL,500.00,29,1,'[\"products\\/01M0HC64G5264Y1HNQW9RYNBZY.jpg\"]','2026-08-20 23:50:04','2026-08-20 23:50:04','[]',NULL,NULL),(15,'Classic Shoulder Bag','Classic Shoulder Bag',NULL,1000.00,NULL,899.00,29,1,'[\"products\\/01M0HC8TXXS9KK093T16BK54S8.jpg\"]','2026-08-20 23:51:33','2026-08-20 23:51:33','[]',NULL,NULL),(16,'Chic Crossbody Bag','Chic Crossbody Bag',NULL,1200.00,NULL,999.00,29,1,'[\"products\\/01M0HCCG2PEDEXGJPPDK6T6VJ2.jpg\"]','2026-08-20 23:53:33','2026-08-20 23:53:33','[]',NULL,NULL),(17,'Little Explorer T-Shirt','Little Explorer T-Shirt',NULL,400.00,NULL,399.00,30,1,'[\"products\\/01M0HFENGKQRAXR6H0JVYZEVVF.jpg\"]','2026-08-21 00:47:09','2026-08-21 00:47:09','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,NULL),(18,'Junior Denim Shirt','Junior Denim Shirt',NULL,700.00,NULL,500.00,30,1,'[\"products\\/01M0HFGNPJCY2SQGJ7AJ41JVBR.jpg\"]','2026-08-21 00:48:15','2026-08-21 00:48:15','[\"S\"]',NULL,NULL),(19,'Mini Explorer Shoes','Mini Explorer Shoes',NULL,700.00,NULL,481.00,31,1,'[\"products\\/01M0HFK0TNA50M85R1NS8RWWNR.jpg\"]','2026-08-21 00:49:32','2026-08-21 00:49:32','[6]',NULL,NULL),(20,'Mini Champ School Bag','Mini Champ School Bag',NULL,1000.00,NULL,999.00,33,1,'[\"products\\/01M0HFR20MT1BHMT9CJNKYR9BF.jpg\"]','2026-08-21 00:52:17','2026-08-21 00:52:17','[]',NULL,NULL),(21,'Little Explorer Backpack','Little Explorer Backpack',NULL,600.00,NULL,499.00,33,1,'[\"products\\/01M0HFTG6M45XWZF5XAXJERJFA.jpg\"]','2026-08-21 00:52:55','2026-08-21 00:53:41','[]',NULL,NULL),(22,'Signature Comfort Shirt','Signature Comfort Shirt',NULL,700.00,NULL,580.00,35,1,'[\"products\\/01M0MZK7HT632N6C0F1A8RY1SF.webp\"]','2026-08-22 09:26:59','2026-08-22 22:42:47','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(24,'Weekend Vibe T-Shirt','Weekend Vibe T-Shirt',NULL,500.00,NULL,NULL,34,1,'[\"products\\/01M0PBA6WFC3CVYDGH5X79KJRJ.webp\"]','2026-08-22 22:11:01','2026-08-22 22:11:01','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(25,'Classic Polo Tee','Classic Polo Tee','Classic Polo Tee',899.00,NULL,799.00,36,1,'[\"products\\/01M0PDAKFK8DQBP7ZCP68GXS11.jpg\"]','2026-08-22 22:46:11','2026-08-22 22:46:11','[\"S\",\"M\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(27,'Royal Derby Shoes','Royal Derby Shoes',NULL,799.00,NULL,699.00,41,1,'[\"products\\/01M0PJM2VZNFGD6RQK3N9S1D5F.webp\"]','2026-08-23 00:18:45','2026-08-23 00:18:45','[6,7,9,8,10,11,12]',NULL,'India (and proud)'),(28,'Heritage Cotton Shirt','Heritage Cotton Shirt',NULL,799.00,NULL,566.00,35,1,'[\"products\\/01M0QY32F2S8NQHNRCQKDD2RWW.webp\"]','2026-08-23 12:58:25','2026-08-23 12:58:25','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(29,'Essential Crew T-Shirt','Essential Crew T-Shirt',NULL,1000.00,NULL,880.00,34,1,'[\"products\\/01M0S7DVPNNB4NHKZ1CPT9Z82X.webp\"]','2026-08-24 01:00:50','2026-08-24 01:00:50','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(30,'Spider-Man: Spider Surge','Spider-Man: Spider Surge',NULL,1500.00,NULL,1400.00,34,1,'[\"products\\/01M11M4029ZZNWN76D99T2383Y.webp\",\"products\\/01M11M403DAKJ7F2TTM4J50CXH.webp\",\"products\\/01M11M403GEVKWDRRK4C30XKMS.webp\",\"products\\/01M11M403HSXNQ7M59HNJTA165.webp\",\"products\\/01M11M403KXX8CN269J9ST68VR.webp\",\"products\\/01M11M403N1GY1DMJFJZDCNTC9.webp\"]','2026-08-27 07:16:34','2026-08-27 07:16:34','[\"S\",\"M\",\"L\",\"XXL\",\"XL\"]',NULL,'India (and proud)'),(31,'The Big Bang Theory: Sheldon Cooper','The Big Bang Theory: Sheldon Cooper',NULL,2500.00,NULL,2000.00,34,1,'[\"products\\/01M11MC8S1HDAMMH6MZ4XEYR0Z.avif\",\"products\\/01M11MC8S30QSBD6ENNEG51679.avif\",\"products\\/01M11MC8S8C3F1BY05A9N708NR.avif\",\"products\\/01M11MC8SAG2M928EZCEQS14P2.avif\",\"products\\/01M11MC8SEH49TC6GHDN091VRR.avif\",\"products\\/01M11MC8SHXE29JKSN87QZJDM5.avif\"]','2026-08-27 07:21:05','2026-08-27 07:21:43','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(32,'Relaxed Shirt: Edge','Relaxed Shirt: Edge',NULL,900.00,NULL,500.00,35,1,'[\"products\\/01M11NNPCAHK36RSVK5CQW7WCT.avif\",\"products\\/01M11NNPCEFABH06FSNVRJFXEF.avif\",\"products\\/01M11NNPCG4XKV6TFSNNF8H3EA.avif\",\"products\\/01M11NNPCH61XZ1K6BQ335HWZW.avif\",\"products\\/01M11NNPCMYX4CSCSTGD5K4CWX.avif\"]','2026-08-27 07:43:42','2026-08-27 07:43:42','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(33,'Striped Shirt: Chrome','Striped Shirt: Chrome',NULL,700.00,NULL,950.00,35,1,'[\"products\\/01M11NSY5T2Z1451JCAEH22CPJ.avif\",\"products\\/01M11NSY5W461XVJSXJK7NKNDY.avif\",\"products\\/01M11NSY5YKM16D97NSJK4YRAM.avif\",\"products\\/01M11NSY60JZDX5V0T7B08CCF5.avif\",\"products\\/01M11NSY62T12AZVNGKET9122D.avif\"]','2026-08-27 07:46:01','2026-08-27 07:46:01','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(34,'TSS Originals: Shadow Dragon','TSS Originals: Shadow Dragon','Material & Care:\n98% Cotton 2% Spandex\nMachine Wash\nCountry of Origin: India (and proud)',1500.00,NULL,1499.00,120,1,'[\"products\\/01M143EENARRBB854E0DT48ZHN.avif\",\"products\\/01M143EEP39AS6KK8MES8EWEET.avif\",\"products\\/01M143EEP50T3DWRYS3H9Y28XQ.avif\",\"products\\/01M143EEP7QB0TDS0RVFN2WP3Y.avif\",\"products\\/01M143EEPB1D3VMPNMW6T32SBP.avif\",\"products\\/01M143EEPKTWW157BGKBQGNFXR.avif\"]','2026-08-28 06:22:54','2026-08-28 06:22:54','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(35,'Herrington Textured Plaid Shirts','Herrington Textured Plaid Shirts','Material & Care:\n100% Cotton\nMachine Wash',960.00,NULL,780.00,121,1,'[\"products\\/01M1447KXCQT4VFDMN90Z5Y0A5.avif\",\"products\\/01M1447KXE69KP1GRJJ14EJXRY.avif\",\"products\\/01M1447KXG5JEK28MNCF8XNV51.avif\",\"products\\/01M1447KXJVEPT17ZG2Z2YCMBC.avif\",\"products\\/01M1447KXM93C2Q7BY3B1Q26RD.avif\",\"products\\/01M1447KXSSQS9G79N6W1V8CSW.avif\"]','2026-08-28 06:36:38','2026-08-28 06:36:38','[\"S\",\"M\",\"L\",\"XL\",\"XXL\"]',NULL,'India (and proud)'),(36,'Souled Socks: Purple Bliss','Souled Socks: Purple Bliss','Material & Care:\n72% Cotton 20% Nylon 6% Elastic 2% Spandex\nMachine Wash',390.00,NULL,200.00,123,1,'[\"products\\/01M145RA0332XT9QRTEH05F42B.avif\",\"products\\/01M145RA060BGW5D6GES6MEHTX.jpg\",\"products\\/01M145RA08AVM0GQ3NY54SGMG2.jpg\",\"products\\/01M145RA0B7G53V15MQ7ZA48ET.jpg\",\"products\\/01M145RA0EG1NFAGQA1J25D3SJ.jpg\",\"products\\/01M145RA0H8PK58YE3K49AM9N9.jpg\"]','2026-08-28 07:03:14','2026-08-28 07:41:21','[\"S\",\"L\",\"XXL\",\"M\",\"XL\"]',NULL,'India (and proud)'),(37,'Inside Out: Sadness','Inside Out: Sadness','Material & Care:\n76% Cotton, 14% Polyester, 8% Nylon, 2% Elastane\nMachine Wash',400.00,NULL,485.00,123,1,'[\"products\\/01M148BTY2PQQFCNXXHHBPPCHX.avif\",\"products\\/01M148BTY6AWJ6XB3BK2NNWBW6.avif\",\"products\\/01M148BTY8C68HKV6DQVE7Z8PZ.avif\",\"products\\/01M148BTYC9QTJ0HBPXHT6ECHD.avif\",\"products\\/01M148BTYF8W1NN1QQF7WTKV9F.avif\"]','2026-08-28 07:48:51','2026-08-28 07:48:51','[\"S\",\"L\",\"XXL\",\"M\",\"XL\"]',NULL,'India (and proud)'),(38,'Men\'s Off White Textured Plus Size Polo T-shirt','Men\'s Off White Textured Plus Size Polo T-shirt',NULL,800.00,NULL,500.00,126,1,'[\"products\\/01M231CTVJV0ZCRWF0253T0FZ9.jpg\",\"products\\/01M231CTVQMBWQ736FMZ55JXMR.jpg\",\"products\\/01M231CTVSGQ14DYN08FK3AC8G.jpg\",\"products\\/01M231CTW0Y5JCW5A77K20CMJR.jpg\"]','2026-09-09 06:43:31','2026-09-09 06:43:31','[\"3XL\",\"4XL\",\"XXL\",\"XL\",\"5XL\",\"6XL\"]',NULL,'India (and proud)'),(39,'Men\'s Blue Oversized Plus Size T-shirt','Men\'s Blue Oversized Plus Size T-shirt',NULL,789.00,NULL,552.00,131,1,'[\"products\\/01M231ZE0E0QW2HCMM76HS0KQV.jpg\",\"products\\/01M231ZE0KC26D3YKYDD8HGT1V.jpg\",\"products\\/01M231ZE0Q2VNES9TB2YKKBZT1.jpg\",\"products\\/01M231ZE0RJ8GRMAXQFXX3HYVH.jpg\"]','2026-09-09 06:53:40','2026-09-09 06:53:40','[\"XXL\",\"4XL\",\"6XL\"]',NULL,'India (and proud)'),(40,'iphone 17','iphone 17',NULL,600.00,NULL,500.00,134,1,'[\"products\\/01M2SCA2A655TGBHJE4NF8ZJXE.webp\"]','2026-09-17 22:57:32','2026-09-17 22:57:32','[]',NULL,'India (and proud)'),(41,'Collectibles: Minions','Collectibles: Minions',NULL,800.00,NULL,5600.00,135,1,'[\"products\\/01M2SDV3JAM6Y3JJNGTYFNE2B5.avif\",\"products\\/01M2SDV3JEKX13M042H1N3JPP2.avif\",\"products\\/01M2SDV3JG0WSQ5TQKMS6MYWDX.avif\",\"products\\/01M2SDV3JKZT9XJMGC5NE0YKZK.avif\",\"products\\/01M2SDV3JN874YWDCDH62YK63M.avif\",\"products\\/01M2SDV3JPYSDJH17CZTJR0ATB.avif\"]','2026-09-17 23:24:19','2026-09-17 23:25:45','[\"One Size\"]',NULL,'India (and proud)');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_notifications`
--

DROP TABLE IF EXISTS `site_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `site_notifications` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `image` varchar(255) DEFAULT NULL,
  `text` text DEFAULT NULL,
  `category_id` bigint(20) unsigned DEFAULT NULL,
  `discount_percentage` tinyint(3) unsigned DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `site_notifications_category_id_foreign` (`category_id`),
  CONSTRAINT `site_notifications_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_notifications`
--

LOCK TABLES `site_notifications` WRITE;
/*!40000 ALTER TABLE `site_notifications` DISABLE KEYS */;
INSERT INTO `site_notifications` VALUES (2,'01M8CC3AQCRD5EZPA1AHJB1ZKM.png','discount sale ',35,10,'2026-11-26 23:49:26','2026-11-27 22:47:45',1,'2026-11-26 12:47:55','2026-11-26 12:49:57');
/*!40000 ALTER TABLE `site_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `middle_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `phone_number` varchar(255) DEFAULT NULL,
  `otp` varchar(255) DEFAULT NULL,
  `otp_expires_at` timestamp NULL DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `address_full_name` varchar(255) DEFAULT NULL,
  `address_mobile_number` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `pincode` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'albin','alosiousalbin91@gmail.com',NULL,'$2y$12$dUj7f.NS0lL51yXRV3Z/6O7MTmSYVvQBEDugAUuwwGce5U8nhgotq','BsE2D5RyI3BDdjXaU5ahyekw6O7flt5NDSgGczhd6Sg4G8TXnnhUPal9Lza4','2026-08-17 09:23:35','2026-09-26 00:46:54',NULL,NULL,NULL,NULL,NULL,NULL,0,'Albin Alosious','08590301089','peruvanthanam kerala,india','685532'),(2,'Albin Alosious','alosiousalbin90@gmail.com',NULL,'$2y$12$.KdjDa3Jspy9YPDBo67J9OJZ2UG.pzLMNCThxcE2jO881JUDFkjxW',NULL,'2026-08-17 10:21:49','2026-08-17 10:21:49','Albin',NULL,'Alosious','8590301089','885286','2026-08-17 10:31:49',0,NULL,NULL,NULL,NULL),(3,'admin@delunh','admin@delunhgmail.com',NULL,'$2y$12$Lz4YHaAU3NHxdTnLz7eGkufTUT4Bd2NF/86jQXV5Ze/C5wGHsIzv.',NULL,'2026-11-07 02:27:28','2026-11-07 02:27:28',NULL,NULL,NULL,NULL,NULL,NULL,0,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'delunh_db'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-27 20:38:31
