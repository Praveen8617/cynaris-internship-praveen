# Week 1 — Day 4: SQL Subqueries & CTEs

- **Track:** Cynaris Solutions — Data Analyst Intern
- **Lesson:** `371` — SQL Subqueries & CTEs
- **Branch:** `feature/week-1-day-4`

## Files

| File | Description |
| :--- | :--- |
| `setup_sales_cte_db.sql` | Sample `sales_reps` and `sales` tables & seed data (SQLite compatible) |
| `queries_day4.sql` | 6 queries covering non-correlated & correlated subqueries, CTE rewrites, chained CTEs, and `EXISTS` |
| `top_performers_cte_export.csv` | Exported CSV result set from Query 5 (chained 2-CTE benchmark report) |

## What's Covered

1. **Non-correlated subquery:** Sales strictly above the overall dataset average (`Query 1`)
2. **Correlated subquery:** Top single-deal performer within each region (`Query 2`)
3. **Nested subquery → CTE rewrite:** Refactors a nested derived-table query into a clean `WITH` clause (`Queries 3 & 4`)
4. **Chaining 2 CTEs:** Combines `rep_performance` and `regional_benchmarks` to calculate quota attainment and regional revenue share (`Query 5`)
5. **`EXISTS` semi-join:** Identifies reps with high-value Electronics deals (`Query 6`)

## How to Run

Execute `setup_sales_cte_db.sql` followed by `queries_day4.sql` in SQLite (or at https://sqliteonline.com).
