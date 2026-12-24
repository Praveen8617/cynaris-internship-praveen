-- Sample Retail Sales Dataset for SQL Aggregations (SQLite compatible)
-- Week 1, Day 3: SQL Aggregations — GROUP BY & HAVING

DROP TABLE IF EXISTS sales;

CREATE TABLE sales (
    order_id     INTEGER PRIMARY KEY,
    customer_id  INTEGER NOT NULL,
    order_date   TEXT NOT NULL,
    region       TEXT NOT NULL,
    category     TEXT NOT NULL,
    product_name TEXT NOT NULL,
    quantity     INTEGER NOT NULL,
    unit_price   REAL NOT NULL,
    total_amount REAL NOT NULL,
    status       TEXT NOT NULL
);

INSERT INTO sales (order_id, customer_id, order_date, region, category, product_name, quantity, unit_price, total_amount, status) VALUES
    (301, 1,  '2025-01-08', 'West',  'Electronics', 'Wireless Mouse',          2,   799.00,  1598.00, 'Delivered'),
    (302, 2,  '2025-01-15', 'South', 'Electronics', 'Mechanical Keyboard',     1,  3499.00,  3499.00, 'Delivered'),
    (303, 3,  '2025-01-22', 'North', 'Furniture',   'Ergonomic Office Chair',  1,  8999.00,  8999.00, 'Delivered'),
    (304, 4,  '2025-01-28', 'East',  'Stationery',  'Notebook Set (Pack)',     4,   249.00,   996.00, 'Delivered'),
    (305, 5,  '2025-02-05', 'West',  'Furniture',   'Standing Desk Converter', 1,  5499.00,  5499.00, 'Delivered'),
    (306, 6,  '2025-02-11', 'South', 'Electronics', 'USB-C Hub Pro',           3,  1299.00,  3897.00, 'Delivered'),
    (307, 7,  '2025-02-18', 'North', 'Electronics', 'Noise-Canceling Headset', 1,  4999.00,  4999.00, 'Delivered'),
    (308, 8,  '2025-02-24', 'East',  'Home Office', 'Desk Lamp LED',           2,   999.00,  1998.00, 'Delivered'),
    (309, 1,  '2025-03-03', 'West',  'Electronics', '27-inch Monitor Pro',     1, 14999.00, 14999.00, 'Delivered'),
    (310, 2,  '2025-03-09', 'South', 'Furniture',   'Laptop Stand Aluminum',   2,  1499.00,  2998.00, 'Delivered'),
    (311, 9,  '2025-03-14', 'North', 'Stationery',  'Gel Pen Box',             5,   199.00,   995.00, 'Cancelled'),
    (312, 10, '2025-03-21', 'East',  'Electronics', 'Webcam HD Pro',           2,  2499.00,  4998.00, 'Delivered'),
    (313, 3,  '2025-03-27', 'North', 'Home Office', 'Cable Organizer Kit',     3,   499.00,  1497.00, 'Delivered'),
    (314, 5,  '2025-04-04', 'West',  'Stationery',  'Sticky Notes Bulk',       6,   149.00,   894.00, 'Delivered'),
    (315, 6,  '2025-04-12', 'South', 'Electronics', 'Bluetooth Speaker',       2,  1899.00,  3798.00, 'Delivered'),
    (316, 7,  '2025-04-19', 'North', 'Furniture',   'Filing Cabinet Mini',     1,  6499.00,  6499.00, 'Shipped');
