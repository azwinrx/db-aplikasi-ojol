SELECT 
    TO_CHAR(order_time, 'Month YYYY') AS bulan,
    COUNT(id) AS total_order
FROM orders
GROUP BY 
    TO_CHAR(order_time, 'Month YYYY'), 
    EXTRACT(YEAR FROM order_time), 
    EXTRACT(MONTH FROM order_time)
ORDER BY 
    EXTRACT(YEAR FROM order_time), 
    EXTRACT(MONTH FROM order_time);