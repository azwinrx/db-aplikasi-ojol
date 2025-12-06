WITH OrderCount AS (
    SELECT 
        TO_CHAR(o.order_time, 'Month YYYY') AS bulan,
        EXTRACT(MONTH FROM o.order_time) as angka_bulan,
        u.name AS nama_customer,
        COUNT(o.id) AS jumlah_order
    FROM orders o
    JOIN users u ON o.customer_id = u.id
    GROUP BY TO_CHAR(o.order_time, 'Month YYYY'), EXTRACT(MONTH FROM o.order_time), u.name
),
Ranking AS (
    SELECT *,
    RANK() OVER (PARTITION BY bulan ORDER BY jumlah_order DESC) as rangking
    FROM OrderCount
)
SELECT bulan, nama_customer, jumlah_order 
FROM Ranking WHERE rangking = 1 ORDER BY angka_bulan;