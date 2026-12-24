# Week 1 — Day 3: SQL Aggregations (`GROUP BY` & `HAVING`)

- **Track:** Cynaris Solutions — Data Analyst Intern
- **Lesson:** `370` — SQL Aggregations — GROUP BY & HAVING
- **Branch:** `feature/week-1-day-3`

## Files

| File | Description |
| :--- | :--- |
| `setup_sales_agg_db.sql` | 16-row retail `sales` dataset across 4 regions, 4 categories, and 4 months (`2025-01` to `2025-04`) |
| `queries_day3.sql` | 8 aggregate queries (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`) + 1 `SUM() OVER()` window function |
| `regional_kpis_export.csv` | Exported CSV result set from Query 2 (regional KPIs) |

## What's Covered

1. **Overall KPI summary:** `COUNT(*)`, `COUNT(DISTINCT customer_id)`, `SUM`, `AVG`, `MIN`, `MAX`
2. **GROUP BY dimensions:** `region`, `category`, month (`strftime('%Y-%m', order_date)`), and `region, category`
3. **Group filtering (`HAVING`):** Filtering regions with revenue `> 10000`, categories with `>= 3` orders and `AVG > 1500`, and combining `WHERE` + `GROUP BY` + `HAVING`
4. **Window function (`SUM() OVER()`):** Row-level detail alongside regional totals (`PARTITION BY region`), cumulative running revenue (`ORDER BY order_date, order_id`), and percentage share of grand total

## How to Run

Execute `setup_sales_agg_db.sql` followed by `queries_day3.sql` in SQLite (or at https://sqliteonline.com).
