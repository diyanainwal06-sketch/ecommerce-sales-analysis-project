CREATE DATABASE indian_ecommerce;
USE indian_ecommerce;

SELECT count(*) from  indian_ecommerce_sales;


-- Preview Dataset
SELECT *
FROM indian_ecommerce_sales
LIMIT 1000;

-- 1.Total Revenue Generated
SELECT SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales;

-- 2.Revenue by Category
SELECT category,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY category
ORDER BY  total_revenue DESC;

-- 3.Revenue by State
SELECT state,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY state
ORDER BY  total_revenue DESC;

-- 4.Monthly Revenue Trend
SELECT Month, SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY Month
ORDER BY Month;


-- 5.Revenue by Gender
SELECT customer_gender ,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY customer_gender;

-- 6.Average Discount by Category
SELECT category,AVG(discount_percent) AS avg_Discount
FROM  indian_ecommerce_sales
GROUP BY category
ORDER BY avg_Discount DESC;

-- 7.Top 10 Highhest Revenue Orders
SELECT order_id,revenue
FROM  indian_ecommerce_sales
ORDER BY revenue DESC
LIMIT 10;

-- 8.Revenue by Zone
SELECT zone,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY zone
ORDER BY  total_revenue  DESC;

-- 9.Revenue During Sales Events
SELECT sales_event,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY sales_event
ORDER BY total_revenue DESC;

-- 10.Revenue by Customer Age
SELECT customer_age,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY customer_age
ORDER BY total_revenue DESC;

-- 11.Total Unit Sold by Category
SELECT category,SUM(units_sold) AS total_units_sold
FROM  indian_ecommerce_sales
GROUP BY category
ORDER BY  total_units_sold DESC;

-- 12.Total Unit Sold by State
SELECT state,SUM(units_sold) AS total_units_sold
FROM  indian_ecommerce_sales
GROUP BY state 
ORDER BY total_units_sold DESC;

-- 13.Revenue by Brand Type(Mass vs Premium)
SELECT brand_type,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY brand_type  
ORDER BY total_revenue DESC;


-- 14.Average Revenue Per Order
SELECT AVG(revenue) AS avg_revenue_per_order
FROM  indian_ecommerce_sales;


-- 15.Category Contribution Percentage
SELECT category,SUM(revenue)AS total_revenue,
(SUM(revenue)/(SELECT SUM(revenue)
FROM indian_ecommerce_sales))*100
AS revenue_percentage
FROM  indian_ecommerce_sales
GROUP BY category;  

-- 16.Age Group Segmentation
SELECT
CASE
WHEN customer_age BETWEEN 18 AND 25 THEN'18-25'
WHEN customer_age BETWEEN 26 AND 35 THEN'26-35'
WHEN customer_age BETWEEN 36 AND 45 THEN'36-45'
ELSE '46+'
END AS age_group,
SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY age_group;  


-- 19.Monthly Revenue by Category
-- 17.Inventory Pressure vs Revenue
SELECT inventory_pressure,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY inventory_pressure ;

-- 18.Competition Intensity vs Revenue
SELECT competition_intensity,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY competition_intensity;

-- 19.Monthly Revenue by Category
SELECT Month,category,SUM(revenue) AS total_revenue
FROM  indian_ecommerce_sales
GROUP BY Month,category 
ORDER BY Month;

-- 20.Top 5 Revenue Generating States During Sales Events
SELECT state,SUM(revenue) AS total_revenue
FROM indian_ecommerce_sales
WHERE sales_event IS NOT NULL
GROUP BY state
ORDER BY total_revenue DESC
LIMIT 5;
