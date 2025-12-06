SELECT 
    CASE WHEN is_logged_in = TRUE THEN 'Sedang Login' ELSE 'Sudah Logout' END AS status,
    COUNT(*) AS jumlah_customer
FROM users
WHERE role = 'customer'
GROUP BY is_logged_in;