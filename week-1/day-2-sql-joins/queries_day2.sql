-- Week 1, Day 2: SQL Joins — Combining Tables
-- Demonstrates INNER, LEFT, RIGHT, and FULL OUTER JOINs, duplicate-row cause & fix,
-- self-joins, and readable table aliases (SQLite 3.39+ compatible).

-- Query 1: INNER JOIN — only customers who have placed orders
SELECT
    c.customer_id,
    c.full_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

-- Query 2: LEFT JOIN — all customers, including those with zero orders
SELECT
    c.customer_id,
    c.full_name,
    c.city,
    o.order_id,
    o.order_date,
    o.status
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

-- Query 3: RIGHT JOIN — all orders, including orphan order 206 (customer_id = 99)
SELECT
    c.customer_id,
    c.full_name,
    o.order_id,
    o.customer_id AS order_customer_id,
    o.order_date,
    o.status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY o.order_id;

-- Query 4: FULL OUTER JOIN — all customers AND all orders (unmatched on both sides)
-- Export target -> full_outer_join_export.csv
SELECT
    c.customer_id,
    c.full_name,
    c.city,
    o.order_id,
    o.customer_id AS order_customer_id,
    o.order_date,
    o.status
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id
ORDER BY COALESCE(c.customer_id, o.customer_id), o.order_id;

-- Query 5: Duplicate rows problem — 1-to-many JOIN between orders and order_items
-- Because orders 201, 202, and 203 have multiple items, each order_id repeats once per item.
SELECT
    o.order_id,
    o.order_date,
    o.status,
    oi.product_name,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
ORDER BY o.order_id, oi.item_id;

-- Query 6: Fixing duplicate rows — pre-aggregate order_items before joining to orders
-- Returns exactly 1 row per order with accurate item_count and order_total.
WITH item_totals AS (
    SELECT
        oi.order_id,
        COUNT(*) AS item_count,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM order_items AS oi
    GROUP BY oi.order_id
)
SELECT
    o.order_id,
    c.full_name,
    o.order_date,
    o.status,
    it.item_count,
    it.order_total
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
INNER JOIN item_totals AS it
    ON o.order_id = it.order_id
ORDER BY o.order_id;

-- Query 7: Self-join (hierarchy) — match each employee with their manager
SELECT
    e.employee_id,
    e.full_name AS employee_name,
    e.role AS employee_role,
    COALESCE(m.full_name, 'None (Top Level)') AS manager_name,
    COALESCE(m.role, '-') AS manager_role
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;

-- Query 8: Self-join (same-city pairs) — find distinct pairs of customers in the same city
SELECT
    c1.city,
    c1.full_name AS customer_a,
    c2.full_name AS customer_b
FROM customers AS c1
INNER JOIN customers AS c2
    ON c1.city = c2.city
   AND c1.customer_id < c2.customer_id
ORDER BY c1.city, c1.customer_id;
