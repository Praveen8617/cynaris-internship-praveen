# Cynaris Solutions — Data Analyst Internship

Repository for daily learning deliverables and projects for the **Data Analyst Intern** track at Cynaris Solutions.

## Structure

```text
cynaris-internship-praveen/
├── week-1/
│   └── day-1-sql-fundamentals/
│       ├── setup_sales_db.sql            # Sample sales schema & seed data (SQLite compatible)
│       ├── queries_day1.sql              # 10 SELECT / WHERE / operator queries
│       └── high_value_orders_export.csv  # Exported CSV result set (Query 10)
├── .gitignore
└── README.md
```

## Week 1 — Day 1: SQL Fundamentals (`SELECT`, `FROM`, `WHERE`)

- **Branch:** `feature/week-1-day-1`
- **Deliverables:**
  - `queries_day1.sql`: 10 working queries covering `SELECT`, `FROM`, `WHERE`, `AND`, `OR`, `NOT`, `LIKE`, `IN`, `BETWEEN`, and `IS NULL`.
  - `setup_sales_db.sql`: Sample `customers` and `orders` dataset (with realistic NULLs) to run the queries locally.
  - `high_value_orders_export.csv`: Result set exported from Query 10.
- **How to Verify Locally (Python + SQLite):**
  Run `setup_sales_db.sql` followed by `queries_day1.sql` in SQLite (or at https://sqliteonline.com).
