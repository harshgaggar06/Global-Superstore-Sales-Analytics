Project      : Global Superstore Sales Analytics
Author       : Harsh Gaggar
Database     : PostgreSQL
Dataset      : Global Superstore

Description:
This SQL script contains the queries used to analyze the
Global Superstore dataset before creating the Power BI
dashboard.

The queries cover:
• KPI Generation
• Sales Analysis
• Profit Analysis
• Customer Analysis
• Product Analysis
• Market & Regional Analysis
• Business Classification using CASE statements

------------------------------------------------------------
-- SECTION 1 : OVERALL BUSINESS KPIs
-- Purpose: Calculate high-level business metrics used in dashboard KPIs.
------------------------------------------------------------

-- Total Orders
SELECT COUNT(*) AS total_orders
FROM global_superstore;

-- Total Profit
SELECT ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore;

-- Total Sales
SELECT ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore;

-- Average Discount
SELECT ROUND(AVG("Discount"),2) AS avg_discount
FROM global_superstore;

-- Total Quantity Sold
SELECT SUM("Quantity") AS total_quantity
FROM global_superstore;

-- Total Countries
SELECT COUNT(DISTINCT "Country") AS countries
FROM global_superstore;

-- Total Markets
SELECT COUNT(DISTINCT "Market") AS markets
FROM global_superstore;


------------------------------------------------------------
-- SECTION 2 : TOP PERFORMING ORDERS
-- Purpose: Identify orders with the highest sales and profits.
------------------------------------------------------------

SELECT *
FROM global_superstore
ORDER BY "Sales" DESC
LIMIT 10;

SELECT
    "Order ID",
    "Sales",
    "Profit"
FROM global_superstore
ORDER BY "Profit" DESC
LIMIT 10;


------------------------------------------------------------
-- SECTION 3 : LOSS ANALYSIS
-- Purpose: Identify transactions generating losses.
------------------------------------------------------------

SELECT *
FROM global_superstore
WHERE "Profit" < 0;


------------------------------------------------------------
-- SECTION 4 : MARKET PERFORMANCE ANALYSIS
-- Purpose: Compare markets using Sales, Profit and Profitability.
------------------------------------------------------------

SELECT
    "Market",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Market"
ORDER BY total_sales DESC;

SELECT
    "Market",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Market"
ORDER BY total_profit DESC;

SELECT
    "Market",
    ROUND(AVG("Profit"),2) AS avg_profit
FROM global_superstore
GROUP BY "Market"
ORDER BY avg_profit DESC;

SELECT
    "Market",
    ROUND((SUM("Profit")/SUM("Sales"))*100,2)
AS profit_margin
FROM global_superstore
GROUP BY "Market"
ORDER BY profit_margin DESC
LIMIT 5;

SELECT
"Market",
ROUND(SUM("Sales")/
COUNT(DISTINCT "Order ID"),2)
AS avg_order_value
FROM global_superstore
GROUP BY "Market"
ORDER BY avg_order_value DESC;


------------------------------------------------------------
-- SECTION 5 : CATEGORY PERFORMANCE
-- Purpose: Analyze category-wise sales, profit and margins.
------------------------------------------------------------

SELECT
    "Category",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Category"
ORDER BY total_sales DESC;

SELECT
    "Category",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Category"
ORDER BY total_profit DESC;

SELECT
    "Category",
    ROUND(SUM("Profit"),2) AS total_profit,
    ROUND(SUM("Sales"),2) AS total_sales,
    ROUND((SUM("Profit")/SUM("Sales"))*100,2) AS profit_margin
FROM global_superstore
GROUP BY "Category"
ORDER BY profit_margin DESC;

SELECT
"Category",
ROUND(AVG("Discount"),2)
AS avg_discount
FROM global_superstore
GROUP BY "Category"
ORDER BY avg_discount DESC;

SELECT
    "Category",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Category"
HAVING SUM("Profit") < 0;


------------------------------------------------------------
-- SECTION 6 : SEGMENT ANALYSIS
------------------------------------------------------------

SELECT
    "Segment",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Segment"
ORDER BY total_sales DESC;

SELECT
    "Segment",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Segment"
ORDER BY total_profit DESC;


------------------------------------------------------------
-- SECTION 7 : STATE ANALYSIS
------------------------------------------------------------

SELECT
    "State",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "State"
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    "State",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "State"
ORDER BY total_profit DESC
LIMIT 10;

SELECT
"State",
ROUND(SUM("Profit"),2)
AS total_profit,
RANK() OVER(
ORDER BY SUM("Profit") DESC
) AS state_rank
FROM global_superstore
GROUP BY "State";


------------------------------------------------------------
-- SECTION 8 : YEARLY PERFORMANCE
------------------------------------------------------------

SELECT
    "Year",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Year"
ORDER BY "Year";

SELECT
    "Year",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Year"
ORDER BY "Year";

SELECT
    "Year",
    COUNT(*) AS total_orders
FROM global_superstore
GROUP BY "Year"
ORDER BY "Year";


------------------------------------------------------------
-- SECTION 9 : SHIPPING ANALYSIS
------------------------------------------------------------

SELECT
    "Ship Mode",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;

SELECT
    "Ship Mode",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Ship Mode"
ORDER BY total_profit DESC;


------------------------------------------------------------
-- SECTION 10 : PRODUCT ANALYSIS
------------------------------------------------------------

SELECT
    "Product ID",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Product ID"
ORDER BY total_sales DESC
LIMIT 10;

SELECT
    "Product ID",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Product ID"
ORDER BY total_profit DESC
LIMIT 10;


------------------------------------------------------------
-- SECTION 11 : CUSTOMER ANALYSIS
------------------------------------------------------------

SELECT
    "Customer ID",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Customer ID"
ORDER BY total_sales DESC
LIMIT 5;

SELECT
    "Customer ID",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Customer ID"
ORDER BY total_profit DESC
LIMIT 5;

SELECT
    "Customer ID",
    ROUND(SUM("Profit"),2) AS total_profit
FROM global_superstore
GROUP BY "Customer ID"
HAVING SUM("Profit") < 0;


------------------------------------------------------------
-- SECTION 12 : CROSS ANALYSIS
------------------------------------------------------------

SELECT
    "Market",
    "Category",
    ROUND(SUM("Sales"),2) AS total_sales
FROM global_superstore
GROUP BY "Market","Category"
ORDER BY "Market", total_sales DESC;


------------------------------------------------------------
-- SECTION 13 : BUSINESS CLASSIFICATION (CASE)
------------------------------------------------------------

SELECT
    "Order ID",
    "Sales",
    "Profit",
    CASE
        WHEN "Profit" < 0 THEN 'Loss'
        WHEN "Profit" BETWEEN 0 AND 100 THEN 'Low Profit'
        WHEN "Profit" BETWEEN 100 AND 500 THEN 'Medium Profit'
        ELSE 'High Profit'
    END AS profit_category
FROM global_superstore
ORDER BY "Profit" DESC;

SELECT
    CASE
        WHEN "Profit" < 0 THEN 'Loss'
        WHEN "Profit" BETWEEN 0 AND 100 THEN 'Low Profit'
        WHEN "Profit" BETWEEN 100 AND 500 THEN 'Medium Profit'
        ELSE 'High Profit'
    END AS profit_category,
    COUNT(*) AS total_orders
FROM global_superstore
GROUP BY profit_category
ORDER BY total_orders DESC;

SELECT
    "Order ID",
    "Discount",
    CASE
        WHEN "Discount" = 0 THEN 'No Discount'
        WHEN "Discount" <= 0.20 THEN 'Low Discount'
        ELSE 'High Discount'
    END AS discount_level
FROM global_superstore;
