-- ============================================================
-- FILE 5: 05_advanced_analytics.sql
-- PURPOSE: Advanced SQL queries using Window Functions and CTEs
-- AUTHOR: Priyansh Saini
-- NOTE: These queries show more complex SQL skills that
--       interviewers specifically look for
-- ============================================================


USE WAREHOUSE ANALYTICS_WH;
USE DATABASE SALES_DW;
USE SCHEMA ECOMMERCE;


-- -------------------------------------------------------
-- QUERY 6: Running Total Sales by Month (Window Function)
-- -------------------------------------------------------
-- BUSINESS QUESTION: What is our cumulative sales total over time?
-- Running total means: add each month's sales to the previous total

-- HOW IT WORKS:
-- The inner SUM(SALES) gives monthly sales for each month
-- The outer SUM(...) OVER (ORDER BY MONTH) adds them cumulatively
-- So January = Jan sales
--    February = Jan + Feb sales
--    March    = Jan + Feb + Mar sales ... and so on

SELECT
    DATE_TRUNC('MONTH', ORDER_DATE)  AS MONTH,
    ROUND(SUM(SALES), 2)             AS MONTHLY_SALES,
    ROUND(
        SUM(SUM(SALES)) OVER (
            ORDER BY DATE_TRUNC('MONTH', ORDER_DATE)
        ),
    2)                               AS RUNNING_TOTAL_SALES
FROM ORDERS
GROUP BY DATE_TRUNC('MONTH', ORDER_DATE)
ORDER BY MONTH;


-- -------------------------------------------------------
-- QUERY 7: Top 3 Products by Sales within Each Category
-- -------------------------------------------------------
-- BUSINESS QUESTION: What are the best selling products
-- in each of the 3 categories?

-- HOW IT WORKS:
-- Step 1 (inside the CTE): Calculate total sales per product
--         and assign a RANK within each category using
--         PARTITION BY CATEGORY — this means ranks reset
--         to 1 for each new category
-- Step 2 (outer query): Filter to keep only top 3 ranks

-- What is a CTE?
-- CTE = Common Table Expression
-- It is a temporary named result that exists only for this query
-- We define it with WITH ... AS (...) and then query it below
-- It makes complex queries much easier to read

WITH RANKED_PRODUCTS AS (

    SELECT
        CATEGORY,
        PRODUCT_NAME,
        ROUND(SUM(SALES), 2) AS TOTAL_SALES,
        RANK() OVER (
            PARTITION BY CATEGORY        -- rank resets for each category
            ORDER BY SUM(SALES) DESC     -- highest sales gets rank 1
        )                    AS RANK_IN_CATEGORY
    FROM ORDERS
    GROUP BY CATEGORY, PRODUCT_NAME

)

SELECT
    CATEGORY,
    RANK_IN_CATEGORY,
    PRODUCT_NAME,
    TOTAL_SALES
FROM RANKED_PRODUCTS
WHERE RANK_IN_CATEGORY <= 3
ORDER BY CATEGORY, RANK_IN_CATEGORY;


-- -------------------------------------------------------
-- QUERY 8: Find All Loss-Making Orders using a CTE
-- -------------------------------------------------------
-- BUSINESS QUESTION: Which orders lost us money?
-- Profit can be negative when discounts are too high

-- This CTE first summarises each order's total profit
-- Then we filter to show only the loss-making ones

WITH ORDER_SUMMARY AS (

    SELECT
        ORDER_ID,
        CUSTOMER_NAME,
        REGION,
        ROUND(SUM(SALES), 2)  AS TOTAL_SALES,
        ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
    FROM ORDERS
    GROUP BY ORDER_ID, CUSTOMER_NAME, REGION

)

SELECT *
FROM ORDER_SUMMARY
WHERE TOTAL_PROFIT < 0           -- only show rows where profit is negative
ORDER BY TOTAL_PROFIT ASC        -- worst losses at the top
LIMIT 20;


-- -------------------------------------------------------
-- QUERY 9: How Do Discounts Affect Profit?
-- -------------------------------------------------------
-- BUSINESS QUESTION: Are we losing money by giving too many discounts?

-- CASE WHEN works like an IF-ELSE statement
-- It checks each row and assigns a label based on the condition

SELECT
    CASE
        WHEN DISCOUNT = 0         THEN 'No Discount'
        WHEN DISCOUNT <= 0.2      THEN 'Low (1% to 20%)'
        WHEN DISCOUNT <= 0.4      THEN 'Medium (21% to 40%)'
        ELSE                           'High (above 40%)'
    END                           AS DISCOUNT_TIER,
    COUNT(*)                      AS TOTAL_ORDERS,
    ROUND(AVG(PROFIT), 2)         AS AVG_PROFIT_PER_ORDER,
    ROUND(SUM(SALES), 2)          AS TOTAL_SALES
FROM ORDERS
GROUP BY DISCOUNT_TIER
ORDER BY AVG_PROFIT_PER_ORDER DESC;


-- -------------------------------------------------------
-- QUERY 10: Shipping Speed by Ship Mode
-- -------------------------------------------------------
-- BUSINESS QUESTION: How fast do we ship by each shipping method?

-- DATEDIFF('day', start_date, end_date) calculates the
-- number of days between two dates

SELECT
    SHIP_MODE,
    ROUND(AVG(DATEDIFF('day', ORDER_DATE, SHIP_DATE)), 1) AS AVG_DAYS_TO_SHIP,
    COUNT(*)                                               AS TOTAL_ORDERS,
    ROUND(SUM(SALES), 2)                                  AS TOTAL_SALES
FROM ORDERS
GROUP BY SHIP_MODE
ORDER BY AVG_DAYS_TO_SHIP ASC;   -- fastest shipping mode at top
