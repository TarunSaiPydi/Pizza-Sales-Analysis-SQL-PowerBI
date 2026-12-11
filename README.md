# Pizza Sales Analysis | SQL Server & Power BI

An end-to-end sales analytics portfolio project using SQL Server queries and a Power BI report to examine pizza sales performance, order trends, product mix, and top-/bottom-performing pizzas.

## Project overview

This repository contains the Power BI report and the SQL analysis queries supplied with the project. The analysis is organized around business KPIs and product/time-based breakdowns.

## Tools and technologies

- **SQL Server / T-SQL** — KPI calculations, aggregation, grouping, filtering, and ranking.
- **Power BI** — interactive sales report and visual analysis.
- **Power Query** — listed in the original project brief as part of the Power BI workflow.

## Repository contents

| File | Description |
|---|---|
| `Pizza_Sales_Analytics.pbix` | Power BI report file. Open with Power BI Desktop. |
| `pizza_sales_analysis.sql` | Readable SQL Server query collection transcribed from the supplied SQL queries document. |
| `Pizza_Sales_SQL_Queries.docx` | Original SQL queries document supplied with the project. |

## Analysis areas

### Core KPIs
- Total revenue
- Average order value
- Total pizzas sold
- Total orders
- Average pizzas per order

### Sales and order breakdowns
- Orders by weekday
- Monthly order trends
- Sales percentage by pizza category
- Sales percentage by pizza size
- Quantity sold by pizza category

### Product performance
- Top five pizzas by revenue
- Bottom five pizzas by revenue
- Top and bottom five pizzas by quantity sold
- Top and bottom five pizzas by number of orders

## How to explore the project

1. Clone or download this repository.
2. Open `Pizza_Sales_Analytics.pbix` using **Power BI Desktop**.
3. To inspect or rerun the SQL analysis, open `pizza_sales_analysis.sql` in SQL Server Management Studio (SSMS) or another SQL Server-compatible editor.
4. The SQL queries expect a table named `pizza_sales` with columns such as `order_id`, `order_date`, `quantity`, `total_price`, `pizza_category`, `pizza_size`, and `pizza_name`.
5. Configure your own SQL Server connection and dataset before executing the queries. A raw database backup or source dataset is not included in this repository.

## Notes and assumptions

- The SQL is written in **Microsoft SQL Server (T-SQL)** syntax (`TOP`, `DATENAME`, and `DATEPART`).
- The supplied queries include month-specific and quarter-specific filters for selected analyses.
- The original Power BI report is included as a `.pbix` file; its visuals and data connection can be inspected in Power BI Desktop.
- No claim is made here about measured business impact or query performance.

## Skills demonstrated

SQL querying, aggregation, KPI calculation, sales analysis, data summarization, Power BI reporting, and business-oriented data visualization.

---

**Portfolio project:** Pizza Sales Analysis using SQL Server and Power BI.
"# Pizza-Sales-Analysis-SQL-PowerBI" 
