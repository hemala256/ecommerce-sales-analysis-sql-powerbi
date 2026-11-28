# E-commerce Sales Analysis | MySQL, Power BI

SQL analysis of e-commerce sales data, with a Power BI dashboard on revenue, profit, cities and order status.

## Dataset
- Sample practice dataset with 3 related tables: customers (200), products (30) and orders (1,000)

## Tools Used
- MySQL (JOINs, GROUP BY, subqueries, CTEs, window functions)
- Power BI (KPI cards, charts, slicers)

## What I Did
- Created the database and tables, and imported the CSV files in MySQL Workbench.
- Cleaned the data: replaced rating 0 with NULL (124 orders have no rating).
- Wrote 7 SQL queries on revenue, top products, monthly trend, category profit and margin, city-wise sales, order status and top customers.
- Used delivered orders only for revenue and profit.
- Built a Power BI dashboard with 6 KPI cards, 4 charts and category/state slicers.

## Key Findings
- Total revenue (delivered orders) is about 13.79 lakh, with a 26.75% profit margin.
- Electronics has the highest revenue but the lowest margin (23.2%). Home & Kitchen has the highest margin (33.4%).
- Coimbatore is the top city by revenue.
- 14.6% of orders are cancelled or returned.

## Files
- `ecommerce_setup.sql`: creates the database and tables
- `ecommerce_analysis.sql`: data cleaning and 7 analysis queries
- `customers.csv`, `products.csv`, `orders.csv`: dataset
- `ecommerce_dashboard.pbix`: Power BI dashboard file

## Dashboard Preview
![E-commerce Dashboard](ecommerce_dashboard.png)
