-- ============================================================
-- FILE 4: 04_analytics.sql
-- PURPOSE: Business analytics queries to understand sales data
-- AUTHOR: Priyansh Saini
-- ============================================================


USE WAREHOUSE ANALYTICS_WH;
USE DATABASE SALES_DW;
USE SCHEMA ECOMMERCE;


-- -------------------------------------------------------
-- QUERY 1: Total Sales and Profit by Category
-- -------------------------------------------------------
-- BUSINESS QUESTION: Which product category makes the most money?
-- We have 3 categories: Furniture, Office Supplies, Technology

-- ROUND(value, 2) rounds to 2 decimal places
-- SUM adds up all values in a column
-- AVG calculates the average
-- GROUP BY groups all rows with the same CATEGORY together

SELECT
    CATEGORY,
    COUNT(*)                         AS TOTAL_ORDERS,
    ROUND(SUM(SALES), 2)             AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2)            AS TOTAL_PROFIT,
    ROUND(AVG(PROFIT / SALES) * 100, 2) AS PROFIT_MARGIN_PCT
FROM ORDERS
GROUP BY CATEGORY
ORDER BY TOTAL_SALES DESC;


-- -------------------------------------------------------
-- QUERY 2: Top 10 Most Profitable Products
-- -------------------------------------------------------
-- BUSINESS QUESTION: Which specific products earn the highest profit?
-- Useful for deciding which products to promote more

SELECT
    PRODUCT_NAME,
    CATEGORY,
    ROUND(SUM(SALES), 2)  AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2) AS TOTAL_PROFIT
FROM ORDERS
GROUP BY PRODUCT_NAME, CATEGORY
ORDER BY TOTAL_PROFIT DESC
LIMIT 10;


-- -------------------------------------------------------
-- QUERY 3: Monthly Revenue Trend
-- -------------------------------------------------------
-- BUSINESS QUESTION: How did sales grow month by month?
-- DATE_TRUNC('MONTH', ORDER_DATE) removes the day part
-- and keeps only the Year-Month, so all orders in
-- January 2024 become 2024-01-01

-- COUNT(DISTINCT ORDER_ID) counts unique orders only
-- (same order ID appearing twice is only counted once)

SELECT
    DATE_TRUNC('MONTH', ORDER_DATE) AS MONTH,
    ROUND(SUM(SALES), 2)            AS MONTHLY_SALES,
    ROUND(SUM(PROFIT), 2)           AS MONTHLY_PROFIT,
    COUNT(DISTINCT ORDER_ID)        AS TOTAL_ORDERS
FROM ORDERS
GROUP BY DATE_TRUNC('MONTH', ORDER_DATE)
ORDER BY MONTH;


-- -------------------------------------------------------
-- QUERY 4: Region-wise Performance
-- -------------------------------------------------------
-- BUSINESS QUESTION: Which region generates the most revenue?
-- We have 4 regions: East, West, Central, South

SELECT
    REGION,
    ROUND(SUM(SALES), 2)           AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2)          AS TOTAL_PROFIT,
    COUNT(DISTINCT CUSTOMER_ID)    AS UNIQUE_CUSTOMERS,
    ROUND(AVG(DISCOUNT) * 100, 2)  AS AVG_DISCOUNT_PCT
FROM ORDERS
GROUP BY REGION
ORDER BY TOTAL_SALES DESC;


-- -------------------------------------------------------
-- QUERY 5: Customer Segment Analysis
-- -------------------------------------------------------
-- BUSINESS QUESTION: Who are our most valuable customers?
-- We have 3 segments: Consumer, Corporate, Home Office

-- AVG(SALES) gives us the average value of a single order
-- Higher average order value = more valuable customer type

SELECT
    SEGMENT,
    COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMERS,
    ROUND(SUM(SALES), 2)        AS TOTAL_SALES,
    ROUND(AVG(SALES), 2)        AS AVG_ORDER_VALUE
FROM ORDERS
GROUP BY SEGMENT
ORDER BY TOTAL_SALES DESC;
