-- ============================================================
-- FILE 6: 06_snowflake_features.sql
-- PURPOSE: Demonstrate features that are unique to Snowflake
-- AUTHOR: Priyansh Saini
-- NOTE: These 3 features are what makes Snowflake special
--       compared to regular SQL databases like SQL Server.
--       Mention these confidently in interviews!
-- ============================================================


USE WAREHOUSE ANALYTICS_WH;
USE DATABASE SALES_DW;
USE SCHEMA ECOMMERCE;


-- -------------------------------------------------------
-- FEATURE 1: TIME TRAVEL
-- -------------------------------------------------------
-- What is Time Travel?
-- Snowflake automatically keeps a history of all changes
-- made to your data for up to 90 days (free plan: 1 day)
-- This means if you accidentally delete or modify data,
-- you can travel back in time and recover it!

-- This is extremely useful in real companies where
-- someone accidentally deletes important data


-- Step 1: Check how many rows we currently have

SELECT COUNT(*) AS ROWS_BEFORE_DELETE
FROM ORDERS;


-- Step 2: Oops! We accidentally deleted all South region orders

DELETE FROM ORDERS
WHERE REGION = 'South';


-- Step 3: Check how many rows are left now
-- You will see fewer rows than before

SELECT COUNT(*) AS ROWS_AFTER_DELETE
FROM ORDERS;


-- Step 4: Use Time Travel to restore the deleted data
-- OFFSET => -180 means go back 180 seconds (3 minutes) in time
-- AT (OFFSET => -180) tells Snowflake to read the table
-- as it was 3 minutes ago, before the deletion happened

CREATE OR REPLACE TABLE ORDERS AS
SELECT *
FROM ORDERS
AT (OFFSET => -180);


-- Step 5: Verify the data is back to the original count

SELECT COUNT(*) AS ROWS_AFTER_RESTORE
FROM ORDERS;


-- -------------------------------------------------------
-- FEATURE 2: ZERO-COPY CLONING
-- -------------------------------------------------------
-- What is Zero-Copy Cloning?
-- In normal databases, if you copy a table you also copy
-- all the data — which takes storage space and time
--
-- In Snowflake, CLONE creates an instant copy of the table
-- WITHOUT duplicating the actual data in storage
-- Both tables share the same data until one of them changes
-- This saves time and money!
--
-- Use case: Create a test copy of production data
-- without paying for double the storage


-- Create an instant backup/copy of ORDERS table

CREATE TABLE ORDERS_BACKUP
CLONE ORDERS;


-- Verify the clone has the same number of rows as original

SELECT COUNT(*) AS ORIGINAL_ROWS FROM ORDERS;
SELECT COUNT(*) AS BACKUP_ROWS   FROM ORDERS_BACKUP;


-- -------------------------------------------------------
-- FEATURE 3: VIEWS FOR REPORTING
-- -------------------------------------------------------
-- What is a View?
-- A View is a saved SQL query that acts like a virtual table
-- You do not store data in a view — it runs the query
-- every time you SELECT from it
--
-- Useful for: creating a simplified version of complex data
-- for reporting, hiding complexity from business users


-- Create a Sales Summary View
-- This summarises sales data by Region, Category and Month
-- Business users can just query this view instead of
-- writing the complex query themselves

CREATE OR REPLACE VIEW SALES_SUMMARY AS
SELECT
    REGION,
    CATEGORY,
    DATE_TRUNC('MONTH', ORDER_DATE) AS MONTH,
    ROUND(SUM(SALES), 2)            AS TOTAL_SALES,
    ROUND(SUM(PROFIT), 2)           AS TOTAL_PROFIT,
    COUNT(DISTINCT ORDER_ID)        AS TOTAL_ORDERS
FROM ORDERS
GROUP BY
    REGION,
    CATEGORY,
    DATE_TRUNC('MONTH', ORDER_DATE);


-- Query the view — works just like querying a normal table

SELECT *
FROM SALES_SUMMARY
ORDER BY MONTH, TOTAL_SALES DESC;


-- Filter the view for just the West region

SELECT *
FROM SALES_SUMMARY
WHERE REGION = 'West'
ORDER BY MONTH;
