CREATE DATABASE cosmetics_sales_db;
USE cosmetics_sales_db;
SELECT *
FROM cosmetics_sales_raw
LIMIT 10;
SET SQL_SAFE_UPDATES=0;
DESCRIBE cosmetics_sales_raw;
ALTER TABLE cosmetics_sales_raw
CHANGE `Sales Person` sales_person VARCHAR(100),
CHANGE `Country` country VARCHAR(50),
CHANGE `Product` product VARCHAR(100),
CHANGE `Amount ($)` amount DECIMAL(10,2),
CHANGE `Boxes Shipped` boxes_shipped INT;
UPDATE cosmetics_sales_raw
SET `Date` = STR_TO_DATE(`Date` , '%d-%m-%Y')
WHERE `Date` IS NOT NULL;
ALTER TABLE cosmetics_sales_raw
MODIFY COLUMN `Date` DATE;
ALTER TABLE cosmetics_sales_raw
CHANGE COLUMN `Date` sales_date DATE;
SELECT sales_date
FROM cosmetics_sales_raw
LIMIT 10;
-- Check missing values 
SELECT 
SUM(sales_person IS NULL) AS missing_sales_person,
SUM(country IS NULL) AS missing_country,
SUM(product IS NULL) AS missing_product,
SUM(amount IS NULL) AS missing_amount,
SUM(boxes_shipped IS NULL) AS missing_boxes_shipped,
SUM(sales_date IS NULL) AS missing_sales_date
FROM cosmetics_sales_raw;
-- Identify duplicate records
SELECT
sales_person,
country,
product,
amount,
boxes_shipped,
sales_date,
COUNT(*) AS duplicate_count
FROM cosmetics_sales_raw
GROUP BY
sales_person,
country,
product,
amount,
boxes_shipped,
sales_date
HAVING COUNT(*) > 1;
-- create a cleaned table using SQL tranformation functions
CREATE TABLE cleaned_cosmetics_sales AS
SELECT
-- remove extra spaces from text fields
TRIM(sales_person) AS sales_person,
TRIM(country) AS country,
TRIM(product) AS product,
-- ensure revenue is stored as decimal
CAST(TRIM(amount) AS DECIMAL(10,2)) AS amount,
-- ensure boxes shipped is stored as integer
CAST(TRIM(boxes_shipped) AS UNSIGNED) AS boxes_shipped,
sales_date
FROM cosmetics_sales_raw;
-- preview cleaned data
SELECT *
FROM cleaned_cosmetics_sales
LIMIT 10;
-- confirm record count
SELECT COUNT(*) AS total_clean_records
FROM cleaned_cosmetics_sales;
SELECT *
FROM cleaned_cosmetics_sales;




















