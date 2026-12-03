-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: localhost    Database: shop_management
-- ------------------------------------------------------
-- Server version	8.0.44

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_categories_name` (`name`),
  CONSTRAINT `ck_categories_name` CHECK ((char_length(trim(`name`)) > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `products`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `sku` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `brand_or_material` varchar(255) DEFAULT NULL,
  `size` varchar(20) NOT NULL,
  `department` varchar(10) NOT NULL,
  `color` varchar(255) NOT NULL,
  `unit_price` decimal(19,2) NOT NULL,
  `stock_quantity` int NOT NULL,
  `low_stock_threshold` int NOT NULL DEFAULT '5',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `category_id` bigint NOT NULL,
  `created_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updated_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_products_sku` (`sku`),
  KEY `fk_products_category` (`category_id`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `ck_products_color` CHECK ((char_length(trim(`color`)) > 0)),
  CONSTRAINT `ck_products_department` CHECK ((`department` in (_utf8mb4'WOMEN',_utf8mb4'MEN',_utf8mb4'UNISEX',_utf8mb4'KIDS'))),
  CONSTRAINT `ck_products_low_stock_threshold` CHECK ((`low_stock_threshold` >= 0)),
  CONSTRAINT `ck_products_name` CHECK ((char_length(trim(`name`)) > 0)),
  CONSTRAINT `ck_products_size` CHECK ((char_length(trim(`size`)) > 0)),
  CONSTRAINT `ck_products_sku` CHECK ((char_length(trim(`sku`)) > 0)),
  CONSTRAINT `ck_products_stock_quantity` CHECK ((`stock_quantity` >= 0)),
  CONSTRAINT `ck_products_unit_price` CHECK ((`unit_price` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `orders`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_reference_number` varchar(50) NOT NULL,
  `order_timestamp` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `total_amount` decimal(31,2) NOT NULL,
  `status` varchar(10) NOT NULL,
  `payment_method` varchar(4) DEFAULT NULL,
  `customer_note` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_orders_reference` (`order_reference_number`),
  KEY `ix_orders_timestamp_id` (`order_timestamp`,`id`),
  CONSTRAINT `ck_orders_payment` CHECK ((`payment_method` in (_utf8mb4'CASH',_utf8mb4'CARD'))),
  CONSTRAINT `ck_orders_reference` CHECK ((char_length(trim(`order_reference_number`)) > 0)),
  CONSTRAINT `ck_orders_status` CHECK ((`status` in (_utf8mb4'COMPLETED',_utf8mb4'CANCELLED'))),
  CONSTRAINT `ck_orders_total` CHECK ((`total_amount` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `order_items`
--

/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `order_id` bigint NOT NULL,
  `product_id` bigint NOT NULL,
  `quantity` int NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `size` varchar(20) NOT NULL,
  `color` varchar(255) NOT NULL,
  `unit_price` decimal(19,2) NOT NULL,
  `line_subtotal` decimal(29,2) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_items_order_product` (`order_id`,`product_id`),
  KEY `fk_order_items_product` (`product_id`),
  CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  CONSTRAINT `fk_order_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `ck_order_items_price` CHECK ((`unit_price` > 0)),
  CONSTRAINT `ck_order_items_quantity` CHECK ((`quantity` >= 1)),
  CONSTRAINT `ck_order_items_subtotal` CHECK ((`line_subtotal` = (`unit_price` * `quantity`)))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 16:00:19
