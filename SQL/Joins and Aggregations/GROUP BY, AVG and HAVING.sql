SELECT
    department,
    CAST(AVG(salary) AS DECIMAL(10,2)) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;
