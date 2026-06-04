-- ============================================================
-- FILE 3: 03_load_data.sql
-- PURPOSE: Upload the CSV file and load it into the ORDERS table
-- AUTHOR: Priyansh Saini
-- NOTE: A "Stage" in Snowflake is a temporary holding area
--       where you upload files before loading into a table
--       Think of it like a waiting room for your data
-- ============================================================


USE WAREHOUSE ANALYTICS_WH;
USE DATABASE SALES_DW;
USE SCHEMA ECOMMERCE;


-- -------------------------------------------------------
-- STEP 1: CREATE A STAGE
-- -------------------------------------------------------
-- A Stage is like a temporary folder inside Snowflake
-- We upload our CSV file here first
-- Then we use COPY INTO to move data from stage into the table

-- FILE_FORMAT tells Snowflake how to read the CSV file:
--   TYPE = 'CSV'                        it is a comma separated file
--   FIELD_OPTIONALLY_ENCLOSED_BY = '"'  some fields are wrapped in quotes
--   SKIP_HEADER = 1                     ignore the first row (column headers)
--   DATE_FORMAT = 'MM/DD/YYYY'          dates in the file look like 01/15/2024

CREATE OR REPLACE STAGE SALES_STAGE
    FILE_FORMAT = (
        TYPE                      = 'CSV'
        FIELD_OPTIONALLY_ENCLOSED_BY = '"'
        SKIP_HEADER               = 1
        DATE_FORMAT               = 'MM/DD/YYYY'
    );


-- -------------------------------------------------------
-- STEP 2: UPLOAD YOUR FILE (Do this manually in the UI)
-- -------------------------------------------------------
-- After running the above query you need to manually upload
-- your CSV file into SALES_STAGE using the Snowflake UI:
--
-- 1. On the left sidebar click the Database icon
-- 2. Go to: SALES_DW > ECOMMERCE > Stages > SALES_STAGE
-- 3. Click the Upload button (top right)
-- 4. Select your "Sample - Superstore.csv" file
-- 5. Wait for upload to complete
-- 6. Then come back here and run STEP 3 below


-- Check that the file was uploaded successfully
-- You should see your CSV file listed here

LIST @SALES_STAGE;


-- -------------------------------------------------------
-- STEP 3: LOAD DATA FROM STAGE INTO TABLE
-- -------------------------------------------------------
-- COPY INTO reads the file from the stage and inserts
-- all rows into our ORDERS table
-- ON_ERROR = 'CONTINUE' means if one row has a problem,
-- skip it and keep loading the rest

COPY INTO ORDERS
FROM @SALES_STAGE
FILE_FORMAT = (
    TYPE                         = 'CSV'
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    SKIP_HEADER                  = 1
    DATE_FORMAT                  = 'MM/DD/YYYY'
)
ON_ERROR = 'CONTINUE';


-- -------------------------------------------------------
-- STEP 4: VERIFY THE DATA LOADED CORRECTLY
-- -------------------------------------------------------

-- Check total number of rows loaded
-- Should show 9994 rows

SELECT COUNT(*) AS TOTAL_ROWS
FROM ORDERS;


-- Preview the first 5 rows to see what the data looks like

SELECT *
FROM ORDERS
LIMIT 5;


-- Check if there are any NULL values in important columns

SELECT
    COUNT(*) - COUNT(ORDER_ID)    AS NULL_ORDER_IDS,
    COUNT(*) - COUNT(SALES)       AS NULL_SALES,
    COUNT(*) - COUNT(PROFIT)      AS NULL_PROFITS,
    COUNT(*) - COUNT(CUSTOMER_ID) AS NULL_CUSTOMERS
FROM ORDERS;
