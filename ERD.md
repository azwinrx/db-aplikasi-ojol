erDiagram

users {
BIGINT id PK
VARCHAR name
VARCHAR email
VARCHAR password
ENUM role "admin, customer, driver"
BOOLEAN is_logged_in
TIMESTAMP created_at
}

orders {
BIGINT id PK
BIGINT customer_id FK
BIGINT driver_id FK
VARCHAR pickup_location
VARCHAR dropoff_location
DECIMAL price
ENUM status "pending, ongoing, completed, cancelled"
TIMESTAMP order_time
TIMESTAMP completed_at
}

user_logs {
BIGINT id PK
BIGINT user_id FK
VARCHAR action "login/logout"
TIMESTAMP log_time
}

users ||--o{ orders : places_order
users ||--o{ orders : takes_order
users ||--o{ user_logs : has_logs
