USE cosmetics_sales_db;
-- total revenue generated from all sales
SELECT 
SUM(amount) AS total_revenue
FROM cleaned_cosmetics_sales;
-- total number of boxes shipped
SELECT 
SUM(boxes_shipped) AS total_boxes_shipped
FROM cleaned_cosmetics_sales;
-- revenue by country
SELECT 
country, 
SUM(amount) AS total_revenue
FROM cleaned_cosmetics_sales
GROUP BY country
ORDER BY total_revenue DESC;
-- revenue by product
SELECT 
product,
SUM(amount) AS total_revenue
FROM cleaned_cosmetics_sales
GROUP BY product
ORDER BY total_revenue DESC;
-- salesperson performance analysis
SELECT 
sales_person,
SUM(amount) AS total_revenue,
SUM(boxes_shipped) AS total_boxes_shipped
FROM cleaned_cosmetics_sales
GROUP BY sales_person
ORDER BY total_revenue DESC;
-- daily revenue trend
SELECT 
sales_date,
SUM(amount) AS daily_revenue
FROM cleaned_cosmetics_sales
GROUP BY sales_date
ORDER BY sales_date;
-- monthly revenue trend
SELECT
YEAR(sales_date) AS year,
MONTH(sales_date) AS month,
SUM(amount) AS monthly_revenue
FROM cleaned_cosmetics_sales
GROUP BY year, month
ORDER BY year, month;
-- product demand based on boxes shipped
SELECT 
product,
SUM(boxes_shipped) AS total_boxes_shipped
FROM cleaned_cosmetics_sales
GROUP BY product
ORDER BY total_boxes_shipped DESC;
-- country and product-wise revenue
SELECT
country,
product,
SUM(amount) AS total_revenue
FROM cleaned_cosmetics_sales
GROUP BY country, product
ORDER BY total_revenue DESC;
