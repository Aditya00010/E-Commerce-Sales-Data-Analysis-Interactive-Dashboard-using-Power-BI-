-- ============================================================
-- E-Commerce Sales Analysis using MySQL + Power BI
-- Complete SQL Setup Script
-- ============================================================

CREATE DATABASE IF NOT EXISTS ecommerce_sales_db;
USE ecommerce_sales_db;

DROP TABLE IF EXISTS ecommerce_sales;

CREATE TABLE ecommerce_sales (
    `Row ID` INT,
    `Order ID` VARCHAR(50),
    `Order Date` DATE,
    `Customer ID` VARCHAR(50),
    `Segment` VARCHAR(50),
    `City` VARCHAR(100),
    `State` VARCHAR(100),
    `Country` VARCHAR(100),
    `Country latitude` DOUBLE,
    `Country longitude` DOUBLE,
    `Region` VARCHAR(100),
    `Market` VARCHAR(100),
    `Subcategory` VARCHAR(100),
    `Category` VARCHAR(100),
    `Product` VARCHAR(255),
    `Quantity` INT,
    `Sales` DECIMAL(10,2),
    `Discount` DECIMAL(5,2),
    `Profit` DECIMAL(10,2)
);

-- ========= OPTIONAL BULK IMPORT =========

SET GLOBAL local_infile = 1;

SHOW VARIABLES LIKE 'local_infile';

LOAD DATA LOCAL INFILE 'D:/Projects/DATA ANALYTICS PROJECTS/E-Commerce-Sales-Dashboard-in-Power-BI-main/Ecommerce Sales.csv'
INTO TABLE ecommerce_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
`Row ID`,
`Order ID`,
@order_date,
`Customer ID`,
`Segment`,
`City`,
`State`,
`Country`,
`Country latitude`,
`Country longitude`,
`Region`,
`Market`,
`Subcategory`,
`Category`,
`Product`,
`Quantity`,
`Sales`,
`Discount`,
`Profit`
)
SET `Order Date` = STR_TO_DATE(@order_date,'%Y-%m-%d');

-- ========= VALIDATION =========

USE ecommerce_sales_db;

SELECT COUNT(*) AS TotalRows
FROM ecommerce_sales;

SELECT *
FROM ecommerce_sales
LIMIT 10;

SELECT
MAX(`Row ID`) AS MaxRowID,
MIN(`Row ID`) AS MinRowID,
COUNT(*) AS TotalRows
FROM ecommerce_sales;

SELECT
COUNT(*) AS TotalRows,
COUNT(DISTINCT `Row ID`) AS DistinctRowIDs,
MIN(`Row ID`) AS MinRowID,
MAX(`Row ID`) AS MaxRowID
FROM ecommerce_sales;

DESCRIBE ecommerce_sales;

SHOW CREATE TABLE ecommerce_sales;

SHOW WARNINGS;

SELECT
MIN(Profit) AS MinProfit,
MAX(Profit) AS MaxProfit,
COUNT(*) AS TotalRows
FROM ecommerce_sales;

-- ========= MAINTENANCE =========

DROP TABLE IF EXISTS ecommerce_sales;

TRUNCATE TABLE ecommerce_sales;

SHOW TABLES;

SELECT DATABASE();

-- ========= PROJECT NOTES =========
-- Database : ecommerce_sales_db
-- Table    : ecommerce_sales
-- Records  : 51,290
-- Backend  : MySQL 8.0.45
-- Frontend : Power BI
