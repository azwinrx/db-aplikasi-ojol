SELECT 
    EXTRACT(HOUR FROM order_time) AS jam,
    COUNT(*) AS total_aktivitas,
    CASE WHEN COUNT(*) >= 2 THEN 'Ramai' ELSE 'Sepi' END AS status
FROM orders
GROUP BY EXTRACT(HOUR FROM order_time)
ORDER BY total_aktivitas DESC;