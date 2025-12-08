SELECT 
    pickup_location AS lokasi,
    COUNT(*) AS jumlah_order
FROM orders
GROUP BY pickup_location
ORDER BY jumlah_order DESC
LIMIT 5;