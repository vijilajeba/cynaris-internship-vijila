-- Cynaris Internship
-- Week 1 - Day 3
-- SQL Aggregations - GROUP BY & HAVING

-- 1. Count total sales
SELECT COUNT(*) AS total_sales FROM sales;

-- 2. Calculate total sales amount
SELECT SUM(amount) AS total_amount FROM sales;

-- 3. Calculate average sales amount
SELECT AVG(amount) AS average_amount FROM sales;

-- 4. Find maximum sales amount
SELECT MAX(amount) AS maximum_amount FROM sales;

-- 5. Find minimum sales amount
SELECT MIN(amount) AS minimum_amount FROM sales;

-- 6. Group sales by region
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region;

-- 7. Group sales by category
SELECT category, SUM(amount) AS total_sales
FROM sales
GROUP BY category;

-- 8. Group sales by month
SELECT strftime('%Y-%m', sale_date) AS sales_month,
       SUM(amount) AS total_sales
FROM sales
GROUP BY sales_month;

-- 9. Filter aggregated results using HAVING
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region
HAVING SUM(amount) > 100000;

-- 10. Window function - Running total
SELECT sale_id, region, amount,
       SUM(amount) OVER (ORDER BY sale_date) AS running_total
FROM sales;