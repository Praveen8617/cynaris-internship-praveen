-- Week 1, Day 4: SQL Subqueries & CTEs
-- Demonstrates non-correlated subqueries, correlated subqueries, rewriting nested
-- subqueries with WITH (CTEs), chaining 2 CTEs, and EXISTS vs IN (SQLite compatible).

-- Query 1: Non-correlated subquery — find all sales above the overall average sale amount
SELECT
    s.sale_id,
    r.rep_name,
    s.region,
    s.product_name,
    s.total_amount
FROM sales AS s
INNER JOIN sales_reps AS r
    ON s.rep_id = r.rep_id
WHERE s.total_amount > (
    SELECT AVG(total_amount)
    FROM sales
)
ORDER BY s.total_amount DESC;

-- Query 2: Correlated subquery — find the top single-deal performer in each region
-- Inner query correlates on s2.region = s1.region to evaluate MAX per region.
SELECT
    s1.region,
    r.rep_name AS top_performer,
    s1.sale_id,
    s1.product_name,
    s1.total_amount AS top_sale_amount
FROM sales AS s1
INNER JOIN sales_reps AS r
    ON s1.rep_id = r.rep_id
WHERE s1.total_amount = (
    SELECT MAX(s2.total_amount)
    FROM sales AS s2
    WHERE s2.region = s1.region
)
ORDER BY s1.total_amount DESC;

-- Query 3: Nested subquery (before CTE rewrite) — reps whose total sales exceed
-- their own region's average rep revenue
SELECT
    rep_summary.rep_id,
    rep_summary.rep_name,
    rep_summary.region,
    rep_summary.rep_revenue
FROM (
    SELECT
        r.rep_id,
        r.rep_name,
        r.region,
        SUM(s.total_amount) AS rep_revenue
    FROM sales_reps AS r
    INNER JOIN sales AS s
        ON r.rep_id = s.rep_id
    GROUP BY r.rep_id, r.rep_name, r.region
) AS rep_summary
WHERE rep_summary.rep_revenue > (
    SELECT AVG(reg_reps.rep_revenue)
    FROM (
        SELECT
            r2.region,
            SUM(s2.total_amount) AS rep_revenue
        FROM sales_reps AS r2
        INNER JOIN sales AS s2
            ON r2.rep_id = s2.rep_id
        GROUP BY r2.rep_id, r2.region
    ) AS reg_reps
    WHERE reg_reps.region = rep_summary.region
)
ORDER BY rep_summary.rep_revenue DESC;

-- Query 4: Nested subquery rewritten cleanly as a CTE using WITH
-- Produces the exact same output as Query 3 with clearer, modular structure.
WITH rep_revenue AS (
    SELECT
        r.rep_id,
        r.rep_name,
        r.region,
        SUM(s.total_amount) AS total_revenue
    FROM sales_reps AS r
    INNER JOIN sales AS s
        ON r.rep_id = s.rep_id
    GROUP BY r.rep_id, r.rep_name, r.region
)
SELECT
    rr.rep_id,
    rr.rep_name,
    rr.region,
    rr.total_revenue
FROM rep_revenue AS rr
WHERE rr.total_revenue > (
    SELECT AVG(rr2.total_revenue)
    FROM rep_revenue AS rr2
    WHERE rr2.region = rr.region
)
ORDER BY rr.total_revenue DESC;

-- Query 5: Chaining 2 CTEs in a single query (export target -> top_performers_cte_export.csv)
-- CTE 1 aggregates revenue and deal count per sales rep;
-- CTE 2 computes regional totals and quota attainment from CTE 1.
WITH rep_performance AS (
    SELECT
        r.rep_id,
        r.rep_name,
        r.region,
        r.monthly_quota,
        COUNT(s.sale_id) AS deals_closed,
        ROUND(SUM(s.total_amount), 2) AS rep_revenue
    FROM sales_reps AS r
    INNER JOIN sales AS s
        ON r.rep_id = s.rep_id
    GROUP BY r.rep_id, r.rep_name, r.region, r.monthly_quota
),
regional_benchmarks AS (
    SELECT
        rp.rep_id,
        rp.rep_name,
        rp.region,
        rp.deals_closed,
        rp.rep_revenue,
        rp.monthly_quota,
        ROUND(100.0 * rp.rep_revenue / rp.monthly_quota, 2) AS quota_attainment_pct,
        ROUND(SUM(rp.rep_revenue) OVER (PARTITION BY rp.region), 2) AS region_total_revenue
    FROM rep_performance AS rp
)
SELECT
    rep_name,
    region,
    deals_closed,
    rep_revenue,
    monthly_quota,
    quota_attainment_pct,
    region_total_revenue,
    ROUND(100.0 * rep_revenue / region_total_revenue, 2) AS regional_share_pct
FROM regional_benchmarks
ORDER BY region, rep_revenue DESC;

-- Query 6: EXISTS vs IN comparison — reps who closed at least one high-value Electronics deal (>= 5,000)
SELECT
    r.rep_id,
    r.rep_name,
    r.region
FROM sales_reps AS r
WHERE EXISTS (
    SELECT 1
    FROM sales AS s
    WHERE s.rep_id = r.rep_id
      AND s.category = 'Electronics'
      AND s.total_amount >= 5000
)
ORDER BY r.rep_id;
