
-- Cynaris Internship
-- Week 1 Day 4: SQL Subqueries & CTEs

-- Task 1: Non-correlated Subquery
SELECT *
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
);

-- Task 2: Correlated Subquery
SELECT
    s1.region,
    s1.sale_id,
    s1.amount
FROM sales s1
WHERE s1.amount = (
    SELECT MAX(s2.amount)
    FROM sales s2
    WHERE s2.region = s1.region
);

-- Task 3: Nested Subquery using CTE
WITH region_totals AS (
    SELECT region, SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
)
SELECT *
FROM region_totals
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM region_totals
);

-- Task 4: Chain 2 CTEs
WITH category_totals AS (
    SELECT category, SUM(amount) AS total_sales
    FROM sales
    GROUP BY category
),
above_average_categories AS (
    SELECT *
    FROM category_totals
    WHERE total_sales > (
        SELECT AVG(total_sales)
        FROM category_totals
    )
)
SELECT *
FROM above_average_categories;
