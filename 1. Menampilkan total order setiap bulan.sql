SELECT 
    TO_CHAR(order_time, 'Month YYYY') AS bulan,
    COUNT(id) AS total_order
FROM orders
WHERE status = 'completed'
GROUP BY bulan