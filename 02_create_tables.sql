-- ============================================================
-- FILE 2: 02_create_tables.sql
-- PURPOSE: Create the ORDERS table to store our sales data
-- AUTHOR: Priyansh Saini
-- NOTE: Always run these USE statements at the top of every
--       file so Snowflake knows which database to work in
-- ============================================================


-- Tell Snowflake which database, schema and warehouse to use
-- We do this at the top of every file as a good practice

USE WAREHOUSE ANALYTICS_WH;
USE DATABASE SALES_DW;
USE SCHEMA ECOMMERCE;


-- -------------------------------------------------------
-- CREATE THE ORDERS TABLE
-- -------------------------------------------------------
-- CREATE OR REPLACE means: if the table already exists,
-- drop it and create a fresh one
-- This is useful when you are learning and want to start over

-- Each column has:
--   a NAME       (what we call it)
--   a DATA TYPE  (what kind of data it stores)

-- Common data types we are using:
--   INTEGER   = whole numbers like 1, 2, 100
--   VARCHAR   = text with a maximum length limit e.g. VARCHAR(50)
--   DATE      = date values like 2024-01-15
--   FLOAT     = decimal numbers like 99.99, 0.25

CREATE OR REPLACE TABLE ORDERS (
    ROW_ID        INTEGER,        -- unique row number
    ORDER_ID      VARCHAR(20),    -- e.g. CA-2016-152156
    ORDER_DATE    DATE,           -- date the order was placed
    SHIP_DATE     DATE,           -- date the order was shipped
    SHIP_MODE     VARCHAR(50),    -- e.g. Second Class, First Class
    CUSTOMER_ID   VARCHAR(20),    -- unique customer identifier
    CUSTOMER_NAME VARCHAR(100),   -- full name of customer
    SEGMENT       VARCHAR(50),    -- Consumer, Corporate or Home Office
    COUNTRY       VARCHAR(50),    -- country of the order
    CITY          VARCHAR(100),   -- city of the order
    STATE         VARCHAR(50),    -- state of the order
    POSTAL_CODE   VARCHAR(20),    -- postal code (kept as text to preserve leading zeros)
    REGION        VARCHAR(20),    -- East, West, Central or South
    PRODUCT_ID    VARCHAR(20),    -- unique product identifier
    CATEGORY      VARCHAR(50),    -- Furniture, Office Supplies or Technology
    SUB_CATEGORY  VARCHAR(50),    -- e.g. Chairs, Phones, Binders
    PRODUCT_NAME  VARCHAR(200),   -- full product name
    SALES         FLOAT,          -- revenue from the sale in USD
    QUANTITY      INTEGER,        -- number of units sold
    DISCOUNT      FLOAT,          -- discount applied e.g. 0.2 means 20%
    PROFIT        FLOAT           -- profit earned (can be negative = loss)
);


-- Verify the table was created
-- DESC shows the structure of the table (column names and types)

DESC TABLE ORDERS;
