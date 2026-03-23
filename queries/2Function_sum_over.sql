--SUM() OVER() with no arguments computes one grand total across ALL rows
SELECT c.name, o.order_date, o.total_amount, SUM(o.total_amount) OVER () AS Total
FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
WHERE
    o.status = 'completed'