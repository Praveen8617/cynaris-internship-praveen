-- Week 1, Day 3: SQL Aggregations — GROUP BY & HAVING
-- 8 aggregate queries (COUNT, SUM, AVG, MAX, MIN, GROUP BY region/category/month, HAVING)
-- plus 1 window function query using SUM() OVER().

-- Query 1 (Aggregate 1/8): Overall business KPI summary across all non-cancelled orders
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value,
    MIN(total_amount) AS min_order_value,
    MAX(total_amount) AS max_order_value
FROM sales
WHERE status <> 'Cancelled';

-- Query 2 (Aggregate 2/8): Sales KPIs grouped by region
-- Export target -> regional_kpis_export.csv
SELECT
    region,
    COUNT(*) AS order_count,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value,
    MIN(total_amount) AS smallest_order,
    MAX(total_amount) AS largest_order
FROM sales
WHERE status <> 'Cancelled'
GROUP BY region
ORDER BY total_revenue DESC;

-- Query 3 (Aggregate 3/8): Sales KPIs grouped by product category
SELECT
    category,
    COUNT(*) AS order_count,
    SUM(quantity) AS units_sold,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value,
    MAX(total_amount) AS max_order_value
FROM sales
WHERE status <> 'Cancelled'
GROUP BY category
ORDER BY total_revenue DESC;

-- Query 4 (Aggregate 4/8): Monthly sales trend grouped by YYYY-MM
SELECT
    strftime('%Y-%m', order_date) AS sales_month,
    COUNT(*) AS order_count,
    COUNT(DISTINCT customer_id) AS active_customers,
    ROUND(SUM(total_amount), 2) AS monthly_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
WHERE status <> 'Cancelled'
GROUP BY strftime('%Y-%m', order_date)
ORDER BY sales_month;

-- Query 5 (Aggregate 5/8): Multi-column GROUP BY region and category
SELECT
    region,
    category,
    COUNT(*) AS order_count,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    MIN(total_amount) AS min_order,
    MAX(total_amount) AS max_order
FROM sales
WHERE status <> 'Cancelled'
GROUP BY region, category
ORDER BY region, total_revenue DESC;

-- Query 6 (Aggregate 6/8): HAVING filter — regions exceeding 10,000 in total revenue
SELECT
    region,
    COUNT(*) AS order_count,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
WHERE status <> 'Cancelled'
GROUP BY region
HAVING SUM(total_amount) > 10000
ORDER BY total_revenue DESC;

-- Query 7 (Aggregate 7/8): HAVING with multiple conditions — categories with >= 3 orders
-- and average order value above 1,500
SELECT
    category,
    COUNT(*) AS order_count,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS avg_order_value
FROM sales
WHERE status <> 'Cancelled'
GROUP BY category
HAVING COUNT(*) >= 3
   AND AVG(total_amount) > 1500
ORDER BY avg_order_value DESC;

-- Query 8 (Aggregate 8/8): WHERE (row-level) + GROUP BY (region, month) + HAVING (group-level)
-- Delivered orders grouped by region & month where monthly regional revenue >= 5,000
SELECT
    region,
    strftime('%Y-%m', order_date) AS sales_month,
    COUNT(*) AS delivered_orders,
    ROUND(SUM(total_amount), 2) AS delivered_revenue,
    MIN(total_amount) AS min_order,
    MAX(total_amount) AS max_order
FROM sales
WHERE status = 'Delivered'
GROUP BY region, strftime('%Y-%m', order_date)
HAVING SUM(total_amount) >= 5000
ORDER BY sales_month, delivered_revenue DESC;

-- Query 9 (Window Function): SUM() OVER() — row-level detail alongside regional total,
-- cumulative running revenue, and share of overall revenue
SELECT
    order_id,
    order_date,
    region,
    category,
    total_amount,
    ROUND(SUM(total_amount) OVER (PARTITION BY region), 2) AS region_total_revenue,
    ROUND(SUM(total_amount) OVER (ORDER BY order_date, order_id), 2) AS running_total_revenue,
    ROUND(100.0 * total_amount / SUM(total_amount) OVER (), 2) AS pct_of_grand_total
FROM sales
WHERE status <> 'Cancelled'
ORDER BY order_date, order_id;
