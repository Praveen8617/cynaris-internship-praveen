# Week 1 — Day 5: Python for Data — Pandas Basics

- **Track:** Cynaris Solutions — Data Analyst Intern
- **Lesson:** `372` — Python for Data — Pandas Basics
- **Branch:** `feature/week-1-day-5`

## Files

| File | Description |
| :--- | :--- |
| `retail_sales_raw.csv` | Raw retail sales dataset (18 rows, includes intentional missing values for cleaning) |
| `analysis_day5.ipynb` | Executed Jupyter Notebook covering CSV loading, EDA, filtering, missing-value handling, groupby aggregation, and CSV export |
| `retail_sales_cleaned.csv` | Cleaned dataset exported from the notebook |
| `regional_summary_day5.csv` | Regional revenue & order KPI summary exported from `.groupby()` |

## What's Covered

1. **Load CSV:** `pd.read_csv("retail_sales_raw.csv")`
2. **Inspect Data:** `.head()`, `.info()`, `.describe()`, `.value_counts()`, and `.isna().sum()`
3. **Select, Filter & Clean:** `.loc` / `.iloc` selection, boolean filtering, handling missing values (`.fillna()`, median imputation by category), and computing `net_amount`
4. **Group & Aggregate:** `.groupby("region")` and `.groupby("category")` with `.agg()` (`count`, `sum`, `mean`, `min`, `max`)
5. **Export CSV:** `to_csv("retail_sales_cleaned.csv", index=False)` and `to_csv("regional_summary_day5.csv", index=False)`

## How to Run

Open `analysis_day5.ipynb` in Jupyter / VS Code and run all cells (requires `pandas`).
