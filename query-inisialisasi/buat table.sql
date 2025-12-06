-- 1. Buat ENUM (Tipe data khusus untuk Role dan Status)
CREATE TYPE user_role AS ENUM ('admin', 'customer', 'driver');
CREATE TYPE order_status AS ENUM ('pending', 'ongoing', 'completed', 'cancelled');

-- 2. Buat Tabel USERS
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role user_role NOT NULL,
    is_logged_in BOOLEAN DEFAULT FALSE, -- Untuk status Real-time (Soal No 5)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Buat Tabel ORDERS
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    driver_id INT, 
    pickup_location VARCHAR(100) NOT NULL,
    dropoff_location VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2),
    status order_status DEFAULT 'pending',
    order_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES users(id),
    CONSTRAINT fk_driver FOREIGN KEY (driver_id) REFERENCES users(id)
);

-- 4. Buat Tabel USER_LOGS (Sesuai Diagram ERD)
CREATE TABLE user_logs (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    action VARCHAR(20), -- 'login' atau 'logout'
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_user_logs FOREIGN KEY (user_id) REFERENCES users(id)
);