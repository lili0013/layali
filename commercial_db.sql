-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : dim. 12 oct. 2025 à 10:57
-- Version du serveur : 9.1.0
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `commercial_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `CATEGORY_CODE` int NOT NULL,
  `CATEGORY_NAME` varchar(50) NOT NULL,
  `DESCRIPTION` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CATEGORY_CODE`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`CATEGORY_CODE`, `CATEGORY_NAME`, `DESCRIPTION`) VALUES
(1, 'Beverages', 'Beverages, coffees, teas'),
(2, 'Condiments', 'Sauces, seasonings, and spices'),
(3, 'Desserts', 'Desserts and sweets'),
(4, 'DairyPRODUCTS', 'Cheeses'),
(5, 'Pasta and Cereals', 'Breads, biscuits, pasta, and cereals'),
(6, 'Meats', 'Prepared meats'),
(7, 'DryPRODUCTS', 'Dried fruits, raisins, others'),
(8, 'Fish and Seafood', 'Fish, seafood, snails'),
(9, 'Computer Equipment', 'Laptops, keyboards, mice');

-- --------------------------------------------------------

--
-- Structure de la table `customers`
--

DROP TABLE IF EXISTS `customers`;
CREATE TABLE IF NOT EXISTS `customers` (
  `CUSTOMER_CODE` int NOT NULL,
  `COMPANY` varchar(100) DEFAULT NULL,
  `ADDRESS` varchar(255) DEFAULT NULL,
  `CITY` varchar(100) DEFAULT NULL,
  `POSTAL_CODE` varchar(20) DEFAULT NULL,
  `COUNTRY` varchar(100) DEFAULT NULL,
  `PHONE` varchar(30) DEFAULT NULL,
  `FAX` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`CUSTOMER_CODE`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `customers`
--

INSERT INTO `customers` (`CUSTOMER_CODE`, `COMPANY`, `ADDRESS`, `CITY`, `POSTAL_CODE`, `COUNTRY`, `PHONE`, `FAX`) VALUES
(0, 'Alfreds Futterkiste', 'Obere Str. 57', 'Berlin', '12209', 'Allemagne', '030-0074321', '030-0076545');

-- --------------------------------------------------------

--
-- Structure de la table `employees`
--

DROP TABLE IF EXISTS `employees`;
CREATE TABLE IF NOT EXISTS `employees` (
  `EMPLOYEE_NUMBER` int NOT NULL,
  `REPORTS_TO` int DEFAULT NULL,
  `LAST_NAME` varchar(50) DEFAULT NULL,
  `FIRST_NAME` varchar(50) DEFAULT NULL,
  `POSITION` varchar(100) DEFAULT NULL,
  `TITLE` varchar(50) DEFAULT NULL,
  `BIRTH_DATE` date DEFAULT NULL,
  `HIRE_DATE` date DEFAULT NULL,
  `SALARY` decimal(10,2) DEFAULT NULL,
  `COMMISSION` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`EMPLOYEE_NUMBER`),
  KEY `REPORTS_TO` (`REPORTS_TO`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Déchargement des données de la table `employees`
--

INSERT INTO `employees` (`EMPLOYEE_NUMBER`, `REPORTS_TO`, `LAST_NAME`, `FIRST_NAME`, `POSITION`, `TITLE`, `BIRTH_DATE`, `HIRE_DATE`, `SALARY`, `COMMISSION`) VALUES
(2, 2, 'Fuller', 'Andrew', 'Vice President', 'Dr.', '0000-00-00', '0000-00-00', 10000.00, NULL),
(8, 2, 'Callahan', 'Laura', 'Sales Assistant', 'Miss', '0000-00-00', '0000-00-00', 2000.00, NULL),
(4, 2, 'Peacock', 'Margaret', 'Sales Representative', 'Mrs.', '0000-00-00', '0000-00-00', 2856.00, 250.00),
(3, 2, 'Leverling', 'Janet', 'Sales Representative', 'Miss', '0000-00-00', '0000-00-00', 3500.00, 1000.00),
(1, 2, 'Davolio', 'Nancy', 'Sales Representative', 'Miss', '0000-00-00', '0000-00-00', 3135.00, 1500.00),
(5, 2, 'Buchanan', 'Steven', 'Sales Manager', 'Mr.', '0000-00-00', '0000-00-00', 8000.00, NULL),
(9, 5, 'Dodsworth', 'Anne', 'Sales Representative', 'Miss', '0000-00-00', '0000-00-00', 2180.00, 0.00),
(6, 5, 'Suyama', 'Michael', 'Sales Representative', 'Mr.', '0000-00-00', '0000-00-00', 2534.00, 600.00),
(7, NULL, 'King', 'Robert', 'Sales Representative', 'Mr.', '0000-00-00', '0000-00-00', 2356.00, 800.00);

-- --------------------------------------------------------

--
-- Structure de la table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `ORDER_NUMBER` int NOT NULL,
  `CUSTOMER_CODE` int DEFAULT NULL,
  `EMPLOYEE_NUMBER` int DEFAULT NULL,
  `ORDER_DATE` date DEFAULT NULL,
  `SHIP_DATE` date DEFAULT NULL,
  `SHIPPING_COST` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ORDER_NUMBER`),
  KEY `CUSTOMER_CODE` (`CUSTOMER_CODE`),
  KEY `EMPLOYEE_NUMBER` (`EMPLOYEE_NUMBER`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
CREATE TABLE IF NOT EXISTS `order_details` (
  `ORDER_NUMBER` int NOT NULL,
  `PRODUCT_REF` int NOT NULL,
  `UNIT_PRICE` decimal(10,2) DEFAULT NULL,
  `QUANTITY` int DEFAULT NULL,
  `DISCOUNT` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`ORDER_NUMBER`,`PRODUCT_REF`),
  KEY `PRODUCT_REF` (`PRODUCT_REF`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `PRODUCT_REF` int NOT NULL,
  `PRODUCT_NAME` varchar(100) DEFAULT NULL,
  `SUPPLIER_NUMBER` int DEFAULT NULL,
  `CATEGORY_CODE` int DEFAULT NULL,
  `QUANTITY` varchar(50) DEFAULT NULL,
  `UNIT_PRICE` decimal(10,2) DEFAULT NULL,
  `UNITS_IN_STOCK` int DEFAULT NULL,
  `UNITS_ON_ORDER` int DEFAULT NULL,
  `UNAVAILABLE` int DEFAULT NULL,
  PRIMARY KEY (`PRODUCT_REF`),
  KEY `SUPPLIER_NUMBER` (`SUPPLIER_NUMBER`),
  KEY `CATEGORY_CODE` (`CATEGORY_CODE`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Structure de la table `suppliers`
--

DROP TABLE IF EXISTS `suppliers`;
CREATE TABLE IF NOT EXISTS `suppliers` (
  `SUPPLIER_NUMBER` int NOT NULL,
  `COMPANY` varchar(100) DEFAULT NULL,
  `ADDRESS` varchar(255) DEFAULT NULL,
  `CITY` varchar(100) DEFAULT NULL,
  `POSTAL_CODE` varchar(20) DEFAULT NULL,
  `COUNTRY` varchar(100) DEFAULT NULL,
  `PHONE` varchar(30) DEFAULT NULL,
  `FAX` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`SUPPLIER_NUMBER`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
