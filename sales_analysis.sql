-- Total Sales and Profit
SELECT SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM superstore;

-- Sales by Region
SELECT region,
       SUM(sales) AS total_sales
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Profit by Category
SELECT category,
       SUM(profit) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

-- Top 5 Customers by Sales
SELECT customer_name,
       SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 5;

-- Sales by Year
SELECT YEAR(order_date) AS year,
       SUM(sales) AS total_sales
FROM superstore
GROUP BY year
ORDER BY year;