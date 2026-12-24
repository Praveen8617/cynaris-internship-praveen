-- Sample Sales Database Schema & Seed Data (SQLite compatible)
-- Week 1, Day 1: SQL Fundamentals — SELECT, FROM, WHERE

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    email       TEXT,
    city        TEXT NOT NULL,
    region      TEXT NOT NULL,
    signup_date TEXT NOT NULL
);

CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER NOT NULL,
    order_date    TEXT NOT NULL,
    product_name  TEXT NOT NULL,
    category      TEXT NOT NULL,
    quantity      INTEGER NOT NULL,
    unit_price    REAL NOT NULL,
    total_amount  REAL NOT NULL,
    status        TEXT NOT NULL,
    coupon_code   TEXT,
    shipped_date  TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

INSERT INTO customers (customer_id, full_name, email, city, region, signup_date) VALUES
    (1, 'Aarav Sharma',    'aarav.sharma@example.com',    'Mumbai',    'West',  '2025-01-10'),
    (2, 'Priya Nair',      'priya.nair@example.com',      'Bengaluru', 'South', '2025-01-18'),
    (3, 'Rohan Verma',     'rohan.verma@workmail.com',    'Delhi',     'North', '2025-02-04'),
    (4, 'Ananya Iyer',     NULL,                          'Chennai',   'South', '2025-02-15'),
    (5, 'Kabir Patel',     'kabir.patel@example.com',     'Ahmedabad', 'West',  '2025-03-02'),
    (6, 'Sneha Kulkarni',  'sneha.k@workmail.com',        'Pune',      'West',  '2025-03-19'),
    (7, 'Vikram Singh',    'vikram.singh@example.com',    'Jaipur',    'North', '2025-04-07'),
    (8, 'Meera Reddy',     NULL,                          'Hyderabad', 'South', '2025-04-21');

INSERT INTO orders (order_id, customer_id, order_date, product_name, category, quantity, unit_price, total_amount, status, coupon_code, shipped_date) VALUES
    (101, 1, '2025-05-01', 'Wireless Mouse',         'Electronics', 2,  799.00,  1598.00, 'Delivered', 'WELCOME10', '2025-05-03'),
    (102, 2, '2025-05-03', 'Mechanical Keyboard',    'Electronics', 1, 3499.00,  3499.00, 'Delivered', NULL,        '2025-05-05'),
    (103, 3, '2025-05-05', 'Ergonomic Office Chair', 'Furniture',   1, 8999.00,  8999.00, 'Shipped',   'SAVE500',   '2025-05-07'),
    (104, 4, '2025-05-08', 'Standing Desk Converter','Furniture',   1, 5499.00,  5499.00, 'Pending',   NULL,        NULL),
    (105, 5, '2025-05-10', 'USB-C Hub Pro',          'Electronics', 3, 1299.00,  3897.00, 'Delivered', 'TECH15',    '2025-05-12'),
    (106, 6, '2025-05-12', 'Notebook Set (Pack)',    'Stationery',  5,  249.00,  1245.00, 'Cancelled', NULL,        NULL),
    (107, 7, '2025-05-15', 'Noise-Canceling Headset','Electronics', 1, 4999.00,  4999.00, 'Delivered', 'SAVE500',   '2025-05-17'),
    (108, 8, '2025-05-18', 'Desk Lamp LED',          'Home Office', 2,  999.00,  1998.00, 'Shipped',   NULL,        '2025-05-20'),
    (109, 1, '2025-05-21', 'Laptop Stand Aluminum',  'Accessories', 2, 1499.00,  2998.00, 'Delivered', 'LOYALTY20', '2025-05-23'),
    (110, 2, '2025-05-24', '27-inch Monitor Pro',    'Electronics', 1, 14999.00, 14999.00,'Delivered', 'TECH15',    '2025-05-26'),
    (111, 3, '2025-05-26', 'Gel Pen Box',            'Stationery',  4,  199.00,   796.00, 'Pending',   NULL,        NULL),
    (112, 5, '2025-05-29', 'Webcam HD Pro',          'Electronics', 1, 2499.00,  2499.00, 'Delivered', NULL,        '2025-05-31');
