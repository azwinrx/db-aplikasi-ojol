-- 1. Insert Data USERS
INSERT INTO users (name, email, password, role, is_logged_in) VALUES 
('Admin Lumo', 'admin@lumo.com', 'pass1', 'admin', TRUE),          -- ID 1
('Budi Santoso', 'budi@mail.com', 'pass2', 'customer', FALSE),     -- ID 2
('Siti Aminah', 'siti@mail.com', 'pass3', 'customer', TRUE),       -- ID 3
('Andi Wijaya', 'andi@mail.com', 'pass4', 'customer', FALSE),      -- ID 4
('Driver Asep', 'asep@ojek.com', 'pass5', 'driver', TRUE),         -- ID 5
('Driver Ujang', 'ujang@ojek.com', 'pass6', 'driver', TRUE),       -- ID 6
('Driver Joko', 'joko@ojek.com', 'pass7', 'driver', FALSE);        -- ID 7

-- 2. Insert Data ORDERS (Bulan Januari, Februari, Maret)
INSERT INTO orders (customer_id, driver_id, pickup_location, dropoff_location, price, status, order_time, completed_at) VALUES
-- JANUARI
(2, 5, 'Stasiun Tebet', 'Kuningan', 15000, 'completed', '2024-01-10 08:00:00', '2024-01-10 08:30:00'),
(2, 6, 'Kuningan', 'Stasiun Tebet', 15000, 'completed', '2024-01-10 17:00:00', '2024-01-10 17:40:00'),
(3, 5, 'Grand Indonesia', 'Sudirman', 12000, 'completed', '2024-01-12 12:00:00', '2024-01-12 12:20:00'),
-- FEBRUARI
(3, 5, 'Stasiun Tebet', 'Kokas', 14000, 'completed', '2024-02-05 10:00:00', '2024-02-05 10:25:00'),
(3, 5, 'Kokas', 'Stasiun Tebet', 14000, 'completed', '2024-02-05 16:00:00', '2024-02-05 16:30:00'),
(2, 7, 'Senayan', 'Blok M', 18000, 'cancelled', '2024-02-22 13:00:00', NULL), 
-- MARET
(4, 6, 'Stasiun Tebet', 'Sudirman', 15000, 'completed', '2024-03-01 07:30:00', '2024-03-01 08:00:00'),
(2, 6, 'Monas', 'Gambir', 10000, 'completed', '2024-03-02 09:00:00', '2024-03-02 09:15:00'),
(3, 5, 'Kemang', 'Pejaten', 15000, 'completed', '2024-03-05 20:00:00', '2024-03-05 20:30:00');

-- 3. Insert Data USER_LOGS (Pelengkap History)
INSERT INTO user_logs (user_id, action, log_time) VALUES
(2, 'login', '2024-01-10 07:55:00'),
(5, 'login', '2024-01-10 07:00:00'),
(2, 'logout', '2024-01-10 09:00:00');