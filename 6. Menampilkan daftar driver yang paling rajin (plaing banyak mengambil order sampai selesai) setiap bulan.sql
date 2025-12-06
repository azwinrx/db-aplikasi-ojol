WITH DriverStats AS (
    SELECT 
        TO_CHAR(o.completed_at, 'Month YYYY') AS bulan,
        EXTRACT(MONTH FROM o.completed_at) as angka_bulan,
        u.name AS nama_driver,
        COUNT(o.id) AS order_selesai
    FROM orders o
    JOIN users u ON o.driver_id = u.id
    WHERE o.status = 'completed'
    GROUP BY TO_CHAR(o.completed_at, 'Month YYYY'), EXTRACT(MONTH FROM o.completed_at), u.name
),
DriverRanking AS (
    SELECT *,
    RANK() OVER (PARTITION BY bulan ORDER BY order_selesai DESC) as rangking
    FROM DriverStats
)
SELECT bulan, nama_driver, order_selesai 
FROM DriverRanking WHERE rangking = 1 ORDER BY angka_bulan;