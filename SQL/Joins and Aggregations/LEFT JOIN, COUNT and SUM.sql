SELECT
    c.customer_name,
    COUNT(o.order_id) AS order_count,
    CAST(COALESCE(SUM(o.amount), 0) AS DECIMAL(10,2))
        AS total_spending
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
