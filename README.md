# Sales Performance Analysis (SQL Server + Excel)

## Overview
This project analyzes retail sales and inventory data using **SQL Server** and presents key metrics through a **dynamic Excel dashboard** connected via **Power Query**.

## Goals
- Compute monthly sales performance (revenue, transactions, units sold)
- Analyze revenue by product category
- Flag low-stock products using a defined threshold
- Calculate month-over-month growth using **CTEs** and **window functions**
- Deliver an Excel dashboard that refreshes from SQL queries

## Tech Stack
- SQL Server (SSMS)
- Excel (Power Query, PivotTables/Charts, Dashboard)
- Git / GitHub

## Data
Three CSV files (intentionally messy for ETL practice):
- `data/sales.csv`
- `data/products.csv`
- `data/inventory.csv`

## SQL Analysis
Key queries are stored in `sql/`:
- `01_monthly_sales_analysis.sql` – Monthly revenue, transactions, units sold
- `02_sales_by_category.sql` – Category revenue (JOIN + NULL handling)
- `03_low_stock_products.sql` – Low-stock flag (threshold-based)
- `04_total_revenue.sql` – Total revenue
- `05_mom_growth.cte.sql` – MoM growth using CTE + LAG + formatting

## Dashboard
Excel dashboard located at `sales_dashboard.xlsx` includes:
- KPI cards (Total Revenue, Total Transactions, Units Sold)
- Monthly Revenue Trend (line chart)
- Monthly Units Sold (column chart)
- [Optional] Slicers for quick filtering (e.g., Year)

## How to Refresh
1. Open `sales_dashboard.xlsx`
2. Go to **Data → Refresh All**
3. Excel will re-run the SQL queries and update charts/KPIs

## Notes
- Dates were normalized to monthly buckets using `DATEFROMPARTS(...)`
- Growth rate output is formatted using `CAST(... AS DECIMAL(10,2))` for clean display

## Screenshots
Add dashboard screenshots here:
- `screenshots/dashboard.png`