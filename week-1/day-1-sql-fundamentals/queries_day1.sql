-- Week 1, Day 1: SQL Fundamentals — SELECT, FROM, WHERE
-- 10 working queries against the sample sales database (setup_sales_db.sql)
-- Covers: SELECT, FROM, WHERE, AND, OR, NOT, LIKE, IN, BETWEEN, IS NULL

-- Query 1: Basic SELECT — retrieve all customers with key profile columns
SELECT customer_id, full_name, city, region, signup_date
FROM customers;

-- Query 2: Simple WHERE comparison — retrieve all delivered orders
SELECT order_id, order_date, product_name, total_amount, status
FROM orders
WHERE status = 'Delivered';

-- Query 3: WHERE with AND — Electronics orders with total amount >= 3000
SELECT order_id, product_name, category, total_amount, status
FROM orders
WHERE category = 'Electronics'
  AND total_amount >= 3000;

-- Query 4: WHERE with OR — orders that are either Pending or Shipped
SELECT order_id, order_date, product_name, total_amount, status
FROM orders
WHERE status = 'Pending'
   OR status = 'Shipped';

-- Query 5: WHERE with NOT — exclude cancelled orders
SELECT order_id, order_date, product_name, category, total_amount, status
FROM orders
WHERE NOT status = 'Cancelled';

-- Query 6: WHERE with LIKE — products whose name contains 'Pro'
SELECT order_id, product_name, category, unit_price, total_amount
FROM orders
WHERE product_name LIKE '%Pro%';

-- Query 7: WHERE with IN — customers located in major West or South cities
SELECT customer_id, full_name, city, region
FROM customers
WHERE city IN ('Mumbai', 'Bengaluru', 'Pune', 'Hyderabad');

-- Query 8: WHERE with BETWEEN — orders placed between May 10 and May 25, 2025
SELECT order_id, order_date, product_name, total_amount, status
FROM orders
WHERE order_date BETWEEN '2025-05-10' AND '2025-05-25';

-- Query 9: WHERE with IS NULL — unshipped orders (no shipped_date recorded yet)
SELECT order_id, customer_id, order_date, product_name, status, shipped_date
FROM orders
WHERE shipped_date IS NULL;

-- Query 10: Combined operators (export target -> high_value_orders_export.csv)
-- Non-cancelled Electronics or Furniture orders between 2000 and 16000 without a missing ship date
SELECT order_id,
       customer_id,
       order_date,
       product_name,
       category,
       quantity,
       total_amount,
       status,
       coupon_code,
       shipped_date
FROM orders
WHERE category IN ('Electronics', 'Furniture')
  AND total_amount BETWEEN 2000 AND 16000
  AND NOT status = 'Cancelled'
  AND shipped_date IS NOT NULL
ORDER BY total_amount DESC;
