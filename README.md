# ❄️ Snowflake Sales Analytics Project

An end-to-end data analytics project built on Snowflake Cloud Data Warehouse,
analysing 9,994 e-commerce orders from the Superstore dataset using advanced
SQL, window functions, CTEs, and Snowflake-specific features.

---

## 📊 Project Overview

| Item | Detail |
|---|---|
| **Platform** | Snowflake Cloud Data Warehouse |
| **Dataset** | Superstore Sales (9,994 rows) |
| **Database** | SALES_DW |
| **Schema** | ECOMMERCE |

---

## 🗂️ Project Structure

```
snowflake-sales-analytics/
├── 01_setup.sql              # Warehouse, Database and Schema setup
├── 02_create_tables.sql      # ORDERS table creation
├── 03_load_data.sql          # Stage creation and CSV data loading
├── 04_analytics.sql          # Core business analytics queries
├── 05_advanced_analytics.sql # Window functions and CTEs
└── 06_snowflake_features.sql # Time Travel, Cloning, Views
```

---

## 📈 Business Questions Answered

- Which product category generates the highest revenue and profit?
- What are the top 10 most profitable products?
- How did monthly sales trend over time?
- Which region performs best in sales and profit?
- How do discounts impact profitability?
- What is the average shipping time per shipping mode?

---

## ❄️ Snowflake-Specific Features Used

| Feature | What it does |
|---|---|
| **Time Travel** | Recovered accidentally deleted data using AT (OFFSET) |
| **Zero-Copy Cloning** | Created instant table backup with no extra storage cost |
| **Views** | Built a SALES_SUMMARY view for simplified reporting |
| **Virtual Warehouse** | Created X-SMALL compute warehouse with auto-suspend |

---

## 🛠️ Tech Stack

- **Snowflake** — Cloud Data Warehouse
- **SQL / Snowflake SQL** — Data loading, transformation and analysis
- **Snowflake Workspaces** — Cloud-based SQL editor
- **Superstore Dataset** — Kaggle e-commerce sales data

---

## 🚀 How to Run

1. Create a free Snowflake account at app.snowflake.com
2. Open Workspaces and create a new project
3. Run each SQL file in order: 01 → 02 → 03 → 04 → 05 → 06
4. Upload the Superstore CSV when prompted in 03_load_data.sql

---

## 👨‍💻 Author

**Priyansh Saini** — github.com/Priyansh1804
