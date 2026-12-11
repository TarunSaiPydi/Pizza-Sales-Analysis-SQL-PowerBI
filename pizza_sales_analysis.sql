-- Pizza Sales Analysis
-- SQL Server queries transcribed from the supplied project document.
-- Expected source table: dbo.pizza_sales
-- Expected columns include: total_price, order_id, quantity, order_date,
-- pizza_category, pizza_size, pizza_name.

-- =========================================================
-- A. KPI ANALYSIS
-- =========================================================

-- 1. Total Revenue
SELECT SUM(total_price) AS Total_Revenue
FROM pizza_sales;

-- 2. Average Order Value
SELECT
    SUM(total_price) / COUNT(DISTINCT order_id) AS Avg_Order_Value
FROM pizza_sales;

-- 3. Total Pizzas Sold
SELECT SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales;

-- 4. Total Orders
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales;

-- 5. Average Pizzas Per Order
SELECT
    CAST(
        CAST(SUM(quantity) AS DECIMAL(10, 2))
        / CAST(COUNT(DISTINCT order_id) AS DECIMAL(10, 2))
        AS DECIMAL(10, 2)
    ) AS Avg_Pizzas_Per_Order
FROM pizza_sales;

-- =========================================================
-- B. TREND AND CATEGORY ANALYSIS
-- =========================================================

-- 6. Total Orders by Weekday
SELECT
    DATENAME(WEEKDAY, order_date) AS Order_Day,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY DATENAME(WEEKDAY, order_date);

-- 7. Monthly Trend for Orders
SELECT
    DATENAME(MONTH, order_date) AS Month_Name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY DATENAME(MONTH, order_date)
ORDER BY Total_Orders DESC;

-- 8. Percentage of Sales by Pizza Category (January)
SELECT
    pizza_category,
    SUM(total_price) AS Total_Sales,
    SUM(total_price) * 100.0
        / (
            SELECT SUM(total_price)
            FROM pizza_sales
            WHERE MONTH(order_date) = 1
        ) AS PCT_Total_Sales
FROM pizza_sales
WHERE MONTH(order_date) = 1
GROUP BY pizza_category;

-- 9. Percentage of Sales by Pizza Size (Quarter 1)
SELECT
    pizza_size,
    CAST(SUM(total_price) AS DECIMAL(10, 2)) AS Total_Sales,
    CAST(
        SUM(total_price) * 100.0
        / (
            SELECT SUM(total_price)
            FROM pizza_sales
            WHERE DATEPART(QUARTER, order_date) = 1
        )
        AS DECIMAL(10, 2)
    ) AS PCT
FROM pizza_sales
WHERE DATEPART(QUARTER, order_date) = 1
GROUP BY pizza_size
ORDER BY PCT DESC;

-- 10. Total Pizzas Sold by Category (February)
SELECT
    pizza_category,
    SUM(quantity) AS Total_Quantity_Sold
FROM pizza_sales
WHERE MONTH(order_date) = 2
GROUP BY pizza_category
ORDER BY Total_Quantity_Sold DESC;

-- =========================================================
-- C. TOP / BOTTOM PIZZA ANALYSIS
-- =========================================================

-- 11. Top 5 Pizzas by Revenue
SELECT TOP 5
    pizza_name,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue DESC;

-- 12. Bottom 5 Pizzas by Revenue
SELECT TOP 5
    pizza_name,
    SUM(total_price) AS Total_Revenue
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Revenue ASC;

-- 13. Top 5 Pizzas by Quantity Sold
SELECT TOP 5
    pizza_name,
    SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold DESC;

-- 14. Bottom 5 Pizzas by Quantity Sold
SELECT TOP 5
    pizza_name,
    SUM(quantity) AS Total_Pizza_Sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Pizza_Sold ASC;

-- 15. Top 5 Pizzas by Number of Orders
SELECT TOP 5
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders DESC;

-- 16. Bottom 5 Pizzas by Number of Orders
SELECT TOP 5
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_Orders ASC;

-- =========================================================
-- D. OPTIONAL FILTER EXAMPLE
-- =========================================================

-- Filter pizza analysis to a specific category.
SELECT TOP 5
    pizza_name,
    COUNT(DISTINCT order_id) AS Total_Orders
FROM pizza_sales
WHERE pizza_category = 'Classic'
GROUP BY pizza_name
ORDER BY Total_Orders ASC;
