--A plain GROUP BY with SUM() collapses everything into one row per customer.
SELECT c.name, SUM(o.total_amount) AS Total
FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
WHERE
    o.status = 'completed'
GROUP BY
    c.name;