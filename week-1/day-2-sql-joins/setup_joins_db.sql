-- Sample Relational Database Schema & Seed Data for SQL Joins (SQLite 3.39+ compatible)
-- Week 1, Day 2: SQL Joins — Combining Tables

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    city        TEXT NOT NULL,
    region      TEXT NOT NULL
);

-- Intentionally omitting FOREIGN KEY on customer_id so order 206 (customer_id = 99)
-- can demonstrate unmatched right-side rows in RIGHT JOIN and FULL OUTER JOIN.
CREATE TABLE orders (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER NOT NULL,
    order_date   TEXT NOT NULL,
    status       TEXT NOT NULL
);

CREATE TABLE order_items (
    item_id      INTEGER PRIMARY KEY,
    order_id     INTEGER NOT NULL,
    product_name TEXT NOT NULL,
    quantity     INTEGER NOT NULL,
    unit_price   REAL NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name   TEXT NOT NULL,
    role        TEXT NOT NULL,
    manager_id  INTEGER,
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

INSERT INTO customers (customer_id, full_name, city, region) VALUES
    (1, 'Aarav Sharma',   'Mumbai',    'West'),
    (2, 'Priya Nair',     'Bengaluru', 'South'),
    (3, 'Rohan Verma',    'Delhi',     'North'),
    (4, 'Ananya Iyer',    'Chennai',   'South'),  -- no orders yet (LEFT JOIN demo)
    (5, 'Kabir Patel',    'Mumbai',    'West'),   -- same city as Aarav (self-join demo)
    (6, 'Sneha Kulkarni', 'Pune',      'West');   -- no orders yet (LEFT JOIN demo)

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
    (201, 1,  '2025-05-01', 'Delivered'),
    (202, 1,  '2025-05-12', 'Shipped'),
    (203, 2,  '2025-05-04', 'Delivered'),
    (204, 3,  '2025-05-09', 'Pending'),
    (205, 5,  '2025-05-15', 'Delivered'),
    (206, 99, '2025-05-18', 'Delivered'); -- orphan guest/deleted customer (RIGHT/FULL JOIN demo)

INSERT INTO order_items (item_id, order_id, product_name, quantity, unit_price) VALUES
    (1,  201, 'Wireless Mouse',          2,  799.00),
    (2,  201, 'Mouse Pad XL',            1,  499.00),
    (3,  202, 'USB-C Hub Pro',           1, 1299.00),
    (4,  202, 'HDMI Cable 2m',           2,  399.00),
    (5,  202, 'Laptop Sleeve',           1,  899.00),
    (6,  203, 'Mechanical Keyboard',     1, 3499.00),
    (7,  203, 'Wrist Rest',              1,  699.00),
    (8,  204, 'Standing Desk Converter', 1, 5499.00),
    (9,  205, 'Webcam HD Pro',           1, 2499.00),
    (10, 206, 'Desk Lamp LED',           2,  999.00);

INSERT INTO employees (employee_id, full_name, role, manager_id) VALUES
    (1, 'Vikram Malhotra', 'Head of Analytics',  NULL),
    (2, 'Neha Kapoor',     'Senior Data Analyst', 1),
    (3, 'Arjun Mehta',     'BI Lead',             1),
    (4, 'Praveen Kumar',   'Data Analyst Intern', 2),
    (5, 'Divya Rao',       'Junior Analyst',      3);
