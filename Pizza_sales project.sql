create database pizza_sales;
use pizza_sales;

-- Total Revenue --
SELECT SUM(total_price) AS Total_Revenue 
FROM pizza_sales;

-- Average Order Value --
SELECT (SUM(total_price) / COUNT(DISTINCT order_id)) AS Avg_order_Value 
FROM pizza_sales;

-- Total Pizzas Sold --
SELECT SUM(quantity) AS Total_pizza_sold 
FROM pizza_sales;

-- Total Orders --
SELECT COUNT(DISTINCT order_id) AS Total_Orders 
FROM pizza_sales;

--  Average Pizzas Per Order --
SELECT CAST(CAST(SUM(quantity) AS DECIMAL(10,2)) / 
CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) AS DECIMAL(10,2))
AS Avg_Pizzas_per_order
FROM pizza_sales;

-- Daily Trend for Total Orders --
SELECT 
    DAYNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS order_day, 
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    pizza_sales
WHERE 
    STR_TO_DATE(order_date, '%d-%m-%Y') IS NOT NULL
GROUP BY 
    order_day, 
    DAYOFWEEK(STR_TO_DATE(order_date, '%d-%m-%Y'))
ORDER BY 
    DAYOFWEEK(STR_TO_DATE(order_date, '%d-%m-%Y'));

-- Monthly Trend for Orders --
SELECT 
    MONTHNAME(STR_TO_DATE(order_date, '%d-%m-%Y')) AS Month_Name, 
    COUNT(DISTINCT order_id) AS Total_Orders
FROM 
    pizza_sales
WHERE 
    STR_TO_DATE(order_date, '%d-%m-%Y') IS NOT NULL
GROUP BY 
    Month_Name, 
    MONTH(STR_TO_DATE(order_date, '%d-%m-%Y'))
ORDER BY 
    MONTH(STR_TO_DATE(order_date, '%d-%m-%Y'));
    
-- % of Sales by Pizza Category --
    SELECT pizza_category, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
    CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
    FROM pizza_sales
    GROUP BY pizza_category;
    
    -- % of Sales by Pizza Size --
	SELECT pizza_size, CAST(SUM(total_price) AS DECIMAL(10,2)) as total_revenue,
    CAST(SUM(total_price) * 100 / (SELECT SUM(total_price) from pizza_sales) AS DECIMAL(10,2)) AS PCT
    FROM pizza_sales
    GROUP BY pizza_size
    ORDER BY pizza_size;
    
    -- Total Pizzas Sold by Pizza Category --
SELECT 
    pizza_category, 
    SUM(quantity) AS total_pizzas_sold
FROM 
    pizza_sales
GROUP BY 
    pizza_category;
    
    -- Top 5 Pizzas by Revenue --
	SELECT 
    pizza_name, 
    SUM(total_price) AS total_revenue
FROM 
    pizza_sales
GROUP BY 
    pizza_name
ORDER BY 
    total_revenue DESC
LIMIT 5;

-- Bottom 5 Pizzas by Revenue --
    SELECT 
    pizza_name, 
    SUM(total_price) AS total_revenue
FROM 
    pizza_sales
GROUP BY 
    pizza_name
ORDER BY 
    total_revenue ASC
LIMIT 5;

-- Top 5 Pizzas by Total Orders -- 
SELECT 
    pizza_name, 
    SUM(quantity) AS total_pizzas_sold
FROM 
    pizza_sales
GROUP BY 
    pizza_name
ORDER BY 
    total_pizzas_sold DESC
LIMIT 5;

-- Bottom 5 Pizzas by Total Orders --
SELECT 
    pizza_name, 
    COUNT(DISTINCT order_id) AS total_orders
FROM 
    pizza_sales
GROUP BY 
    pizza_name
ORDER BY 
    total_orders ASC
LIMIT 5;
 
