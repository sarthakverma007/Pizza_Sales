CREATE DATABASE pizza_db;

USE pizza_db;

SELECT * FROM pizza_sales;

-- Q1 Write an SQL query to calculate the Total Revenue generated from pizza sales.
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;

-- Q2 Write an SQL query to calculate the Average Order Value.
SELECT SUM(total_price) /
 COUNT(DISTINCT order_id) AS 
 average_order_value
FROM pizza_sales;

-- Q3 Write an SQL query to calculate the Total Pizzas Sold.
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

-- Q4 Write an SQL query to calculate the Total Number of Orders Placed.
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

-- Q5 Write an SQL query to calculate the Average Number of Pizzas Sold Per Order.
SELECT ROUND(SUM(quantity) / 
COUNT(DISTINCT order_id), 2) AS avg_pizzas_per_order
FROM pizza_sales;

-- Q6 Write an SQL query to determine the Daily Trend of Total Orders.
SELECT DAYNAME(order_date) AS day_name,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(order_date);

-- Q7 Write an SQL query to determine the Hourly Trend of Total Orders.
SELECT HOUR(order_time) AS hour,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY hour;

-- Q8 Write an SQL query to calculate the Percentage of Sales by Pizza Category.
SELECT pizza_category,
ROUND(SUM(total_price),2) AS total_sales,
ROUND(SUM(total_price) * 100 /
(SELECT SUM(total_price) FROM pizza_sales),2) AS sales_percentage
FROM pizza_sales
GROUP BY pizza_category;

-- Q9 Write an SQL query to calculate the Percentage of Sales by Pizza Size.
SELECT pizza_size,
ROUND(SUM(total_price),2) AS total_sales,
ROUND(SUM(total_price) * 100 /
(SELECT SUM(total_price) FROM pizza_sales),2) AS sales_percentage
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_sales DESC;

-- Q10 Write an SQL query to calculate the Total Number of Pizzas Sold by Pizza Category.
SELECT pizza_category,
SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category
ORDER BY total_pizzas_sold DESC;

-- Q11 Write an SQL query to determine the Top 5 Best-Selling Pizzas based on Total Revenue.
SELECT pizza_name,
SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Q12 Write an SQL query to determine the Bottom 5 Worst-Selling Pizzas based on Total Revenue.
SELECT pizza_name,
SUM(total_price) AS total_revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC
LIMIT 5;

-- Q13 Write an SQL query to determine the Top 5 Best-Selling Pizzas based on Total Quantity Sold.
SELECT pizza_name,
SUM(quantity) AS total_quantity_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity_sold DESC
LIMIT 5;

-- Q14 Write an SQL query to determine the Bottom 5 Worst-Selling Pizzas based on Total Quantity Sold.
SELECT pizza_name,
SUM(quantity) AS total_quantity_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity_sold ASC
LIMIT 5;

-- Q15 Write an SQL query to determine the Top 5 Best-Selling Pizzas based on Total Number of Orders.
SELECT pizza_name,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders DESC
LIMIT 5;

-- Q16 Write an SQL query to determine the Bottom 5 Worst-Selling Pizzas based on Total Number of Orders.
SELECT pizza_name,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_orders ASC
LIMIT 5;