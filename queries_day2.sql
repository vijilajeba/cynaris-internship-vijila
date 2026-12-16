-- 1. INNER JOIN
SELECT employees.name, departments.department
FROM employees
INNER JOIN departments
ON employees.dept_id = departments.dept_id;


-- 2. LEFT JOIN
SELECT employees.name, departments.department
FROM employees
LEFT JOIN departments
ON employees.dept_id = departments.dept_id;


-- 3. RIGHT JOIN
SELECT employees.name, departments.department
FROM employees
RIGHT JOIN departments
ON employees.dept_id = departments.dept_id;


-- 4. FULL OUTER JOIN
SELECT employees.name, departments.department
FROM employees
FULL OUTER JOIN departments
ON employees.dept_id = departments.dept_id;
-- 5. Check duplicate department IDs
SELECT dept_id, COUNT(*) AS total
FROM departments
GROUP BY dept_id
HAVING COUNT(*) > 1;


-- 6. Remove duplicate values from displayed results
SELECT DISTINCT department
FROM departments;
-- 7. SELF JOIN: Find employees in the same department
SELECT
    e1.name AS employee,
    e2.name AS colleague,
    e1.dept_id
FROM employees e1
INNER JOIN employees e2
ON e1.dept_id = e2.dept_id
AND e1.emp_id < e2.emp_id;
-- 8. JOIN using table aliases
SELECT
    e.name,
    d.department
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id;