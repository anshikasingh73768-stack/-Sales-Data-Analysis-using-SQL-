-- ============================================================
-- 📐 Database Schema — Sales Data Analysis
-- Project: Indian E-Commerce Sales Analysis (Jan–Apr 2024)
-- Author: [Your Name]
-- ============================================================
-- HOW TO USE:
--   1. Run this file FIRST to create the database and table
--   2. Import dataset.csv into the `sales` table
--   3. Then run queries.sql for analysis
-- ============================================================


-- ============================================================
-- STEP 1: Create & Select Database
-- ============================================================

CREATE DATABASE IF NOT EXISTS sales_db;
USE sales_db;


-- ============================================================
-- STEP 2: Drop table if it already exists (for clean re-runs)
-- ============================================================

DROP TABLE IF EXISTS sales;


-- ============================================================
-- STEP 3: Create the Main Sales Table
-- ============================================================

CREATE TABLE sales (
    order_id        INT             NOT NULL,           -- Unique order identifier
    customer_id     VARCHAR(10)     NOT NULL,           -- Customer code (e.g. C01)
    customer_name   VARCHAR(100)    NOT NULL,           -- Full name of customer
    product_id      VARCHAR(10)     NOT NULL,           -- Product code (e.g. P01)
    product_name    VARCHAR(100)    NOT NULL,           -- Name of the product
    category        VARCHAR(50)     NOT NULL,           -- Product category
    quantity        INT             NOT NULL,           -- Units ordered
    unit_price      DECIMAL(10, 2)  NOT NULL,           -- Price per unit (₹)
    sales           DECIMAL(10, 2)  NOT NULL,           -- Total sale value = quantity × unit_price (₹)
    order_date      DATE            NOT NULL,           -- Date of order (YYYY-MM-DD)
    city            VARCHAR(50)     NOT NULL,           -- Customer's city
    region          VARCHAR(30)     NOT NULL,           -- Geographic region

    -- Primary Key
    PRIMARY KEY (order_id)
);


-- ============================================================
-- STEP 4: Import Data from CSV
-- ============================================================
-- Option A — MySQL (update the file path to match your system):

-- LOAD DATA INFILE '/path/to/dataset.csv'
-- INTO TABLE sales
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS
-- (order_id, customer_id, customer_name, product_id, product_name,
--  category, quantity, unit_price, sales, order_date, city, region);

-- Option B — Use your SQL client's built-in CSV import feature
--            (recommended for beginners: TablePlus, DBeaver, MySQL Workbench)


-- ============================================================
-- STEP 5: Verify the Import
-- ============================================================

-- Check total rows loaded (should be 40)
SELECT COUNT(*) AS total_rows FROM sales;

-- Preview first 5 rows
SELECT * FROM sales LIMIT 5;

-- Check for any NULL values in critical columns
SELECT *
FROM sales
WHERE order_id IS NULL
   OR customer_name IS NULL
   OR sales IS NULL
   OR order_date IS NULL;


-- ============================================================
-- STEP 6: (Optional) Create Separate Customers & Products Tables
--          Useful for practising JOIN queries
-- ============================================================

-- Customers table
CREATE TABLE IF NOT EXISTS customers (
    customer_id     VARCHAR(10)     NOT NULL,
    customer_name   VARCHAR(100)    NOT NULL,
    city            VARCHAR(50)     NOT NULL,
    region          VARCHAR(30)     NOT NULL,
    PRIMARY KEY (customer_id)
);

-- Products table
CREATE TABLE IF NOT EXISTS products (
    product_id      VARCHAR(10)     NOT NULL,
    product_name    VARCHAR(100)    NOT NULL,
    category        VARCHAR(50)     NOT NULL,
    unit_price      DECIMAL(10, 2)  NOT NULL,
    PRIMARY KEY (product_id)
);

-- Orders table (normalised, references customers & products)
CREATE TABLE IF NOT EXISTS orders (
    order_id        INT             NOT NULL,
    customer_id     VARCHAR(10)     NOT NULL,
    product_id      VARCHAR(10)     NOT NULL,
    quantity        INT             NOT NULL,
    sales           DECIMAL(10, 2)  NOT NULL,
    order_date      DATE            NOT NULL,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id)  REFERENCES products(product_id)
);

-- Populate customers from main sales table
INSERT IGNORE INTO customers (customer_id, customer_name, city, region)
SELECT DISTINCT customer_id, customer_name, city, region
FROM sales;

-- Populate products from main sales table
INSERT IGNORE INTO products (product_id, product_name, category, unit_price)
SELECT DISTINCT product_id, product_name, category, unit_price
FROM sales;

-- Populate orders from main sales table
INSERT IGNORE INTO orders (order_id, customer_id, product_id, quantity, sales, order_date)
SELECT order_id, customer_id, product_id, quantity, sales, order_date
FROM sales;


-- ============================================================
-- STEP 7: Verify Normalised Tables
-- ============================================================

SELECT COUNT(*) AS customer_count FROM customers;   -- Should be 20
SELECT COUNT(*) AS product_count  FROM products;    -- Should be 10
SELECT COUNT(*) AS order_count    FROM orders;      -- Should be 40

-- Quick JOIN test
SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    p.category,
    o.quantity,
    o.sales,
    o.order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products  p ON o.product_id  = p.product_id
LIMIT 5;
