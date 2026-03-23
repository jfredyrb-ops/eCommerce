--customer splits the window into separate groups
SELECT c.name, o.order_date, o.total_amount, SUM(o.total_amount) OVER (
        PARTITION BY
            c.name
    ) AS Total
FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
WHERE
    o.status = 'completed'
ORDER BY c.name, o.order_date;