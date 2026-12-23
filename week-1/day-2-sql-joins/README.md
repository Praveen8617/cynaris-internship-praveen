# Week 1 — Day 2: SQL Joins — Combining Tables

- **Track:** Cynaris Solutions — Data Analyst Intern
- **Lesson:** `369` — SQL Joins — Combining Tables
- **Branch:** `feature/week-1-day-2`

## Files

| File | Description |
| :--- | :--- |
| `setup_joins_db.sql` | Relational dataset (`customers`, `orders` including an unmatched `customer_id = 99`, `order_items`, and `employees`) |
| `queries_day2.sql` | 8 SQLite 3.39+ queries covering all 4 JOIN types, duplicate-row cause & CTE fix, and self-joins |
| `full_outer_join_export.csv` | Exported CSV result set from Query 4 (`FULL OUTER JOIN`, 8 rows) |

## What's Covered

1. **All 4 JOIN types:** `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN`
2. **Duplicate rows in 1-to-many JOINs:** Demonstrated how joining `orders` to `order_items` repeats order rows, and fixed it with a pre-aggregated CTE (`item_totals`)
3. **Self-joins:** Employee-to-manager hierarchy (`employees`) and same-city customer pairs (`customers`)
4. **Readability:** Consistent table aliases (`c`, `o`, `oi`, `e`, `m`)

## How to Run

Execute `setup_joins_db.sql` followed by `queries_day2.sql` in SQLite 3.39+ (or at https://sqliteonline.com).
