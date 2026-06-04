-- ============================================================
-- FILE 1: 01_setup.sql
-- PURPOSE: Set up the Virtual Warehouse, Database and Schema
-- AUTHOR: Priyansh Saini
-- ============================================================


-- STEP 1: Create a Virtual Warehouse
-- A warehouse in Snowflake is NOT where data is stored
-- It is the COMPUTE ENGINE that runs your queries
-- Think of it like turning on a computer before using it
-- X-SMALL is the smallest (and cheapest) size — perfect for learning
-- AUTO_SUSPEND = 60 means it turns off automatically after 60 seconds of no use
-- AUTO_RESUME = TRUE means it turns back on automatically when you run a query

CREATE WAREHOUSE IF NOT EXISTS ANALYTICS_WH
    WAREHOUSE_SIZE = 'X-SMALL'
    AUTO_SUSPEND   = 60
    AUTO_RESUME    = TRUE;


-- STEP 2: Tell Snowflake to use this warehouse for all our queries

USE WAREHOUSE ANALYTICS_WH;


-- STEP 3: Create a Database
-- A database is like a top-level folder that holds all your data
-- All our tables and schemas will live inside SALES_DW

CREATE DATABASE IF NOT EXISTS SALES_DW;


-- STEP 4: Tell Snowflake to use this database

USE DATABASE SALES_DW;


-- STEP 5: Create a Schema
-- A schema is a folder inside the database
-- It helps organise tables by topic or department
-- We are calling ours ECOMMERCE since we are working with sales data

CREATE SCHEMA IF NOT EXISTS ECOMMERCE;


-- STEP 6: Tell Snowflake to use this schema

USE SCHEMA ECOMMERCE;


-- STEP 7: Verify everything was created correctly
-- This shows all the schemas inside our SALES_DW database
-- You should see ECOMMERCE listed here

SHOW SCHEMAS IN DATABASE SALES_DW;
