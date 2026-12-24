-- Sample Sales & Sales Representatives Database for Subqueries & CTEs (SQLite compatible)
-- Week 1, Day 4: SQL Subqueries & CTEs

DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS sales_reps;

CREATE TABLE sales_reps (
    rep_id        INTEGER PRIMARY KEY,
    rep_name      TEXT NOT NULL,
    region        TEXT NOT NULL,
    monthly_quota REAL NOT NULL
);

CREATE TABLE sales (
    sale_id      INTEGER PRIMARY KEY,
    rep_id       INTEGER NOT NULL,
    region       TEXT NOT NULL,
    category     TEXT NOT NULL,
    product_name TEXT NOT NULL,
    sale_date    TEXT NOT NULL,
    total_amount REAL NOT NULL,
    status       TEXT NOT NULL,
    FOREIGN KEY (rep_id) REFERENCES sales_reps (rep_id)
);

INSERT INTO sales_reps (rep_id, rep_name, region, monthly_quota) VALUES
    (1, 'Aarav Sharma',   'West',  12000.00),
    (2, 'Sneha Kulkarni', 'West',  10000.00),
    (3, 'Priya Nair',     'South', 11000.00),
    (4, 'Ananya Iyer',    'South',  9000.00),
    (5, 'Rohan Verma',    'North', 11500.00),
    (6, 'Vikram Singh',   'North',  9500.00),
    (7, 'Meera Reddy',    'East',   8500.00),
    (8, 'Kabir Patel',    'East',   8000.00);

INSERT INTO sales (sale_id, rep_id, region, category, product_name, sale_date, total_amount, status) VALUES
    (401, 1, 'West',  'Electronics', '27-inch Monitor Pro',     '2025-05-02', 14999.00, 'Closed Won'),
    (402, 1, 'West',  'Accessories', 'USB-C Dock Ultra',        '2025-05-08',  4200.00, 'Closed Won'),
    (403, 2, 'West',  'Furniture',   'Standing Desk Converter', '2025-05-11',  5499.00, 'Closed Won'),
    (404, 2, 'West',  'Stationery',  'Office Supply Bundle',    '2025-05-19',  1450.00, 'Closed Won'),
    (405, 3, 'South', 'Electronics', 'Workstation Laptop Stand','2025-05-03',  6800.00, 'Closed Won'),
    (406, 3, 'South', 'Electronics', 'Mechanical Keyboard',     '2025-05-12',  3499.00, 'Closed Won'),
    (407, 4, 'South', 'Furniture',   'Ergonomic Task Chair',    '2025-05-15',  8999.00, 'Closed Won'),
    (408, 4, 'South', 'Home Office', 'LED Desk Lamp',           '2025-05-22',  1998.00, 'Closed Won'),
    (409, 5, 'North', 'Electronics', 'Conference Webcam 4K',    '2025-05-04', 11200.00, 'Closed Won'),
    (410, 5, 'North', 'Furniture',   'Modular Filing Cabinet',  '2025-05-16',  6499.00, 'Closed Won'),
    (411, 6, 'North', 'Electronics', 'Noise-Canceling Headset', '2025-05-18',  4999.00, 'Closed Won'),
    (412, 6, 'North', 'Accessories', 'Laptop Cooling Pad',      '2025-05-25',  1850.00, 'Closed Won'),
    (413, 7, 'East',  'Electronics', 'Smart Projector Mini',    '2025-05-06',  9800.00, 'Closed Won'),
    (414, 7, 'East',  'Home Office', 'Mesh Back Support',       '2025-05-14',  2200.00, 'Closed Won'),
    (415, 8, 'East',  'Electronics', 'Wireless Presenter Pro',  '2025-05-20',  2950.00, 'Closed Won'),
    (416, 8, 'East',  'Stationery',  'Whiteboard Kit',          '2025-05-27',  1650.00, 'Closed Won');
