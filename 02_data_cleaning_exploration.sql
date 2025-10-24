-- Step 2 — Data Cleaning & Exploration
-- Check total records
USE sainsburys_project;
SELECT COUNT(*) AS total_rows
FROM supermarket_prices;

-- Preview first 10 rows
SELECT * FROM supermarket_prices LIMIT 10;

-- Check which supermarkets are included
SELECT DISTINCT supermarket
FROM supermarket_prices;

-- Rename Price columnn names
USE sainsburys_project;

ALTER TABLE supermarket_prices
    CHANGE `prices_(Â£)` prices DOUBLE,
    CHANGE `prices_unit_(Â£)` prices_unit DOUBLE,
    CHANGE date date_int INT;
    
-- Check column names
DESCRIBE supermarket_prices;

-- Check for missing/null values
USE sainsburys_project;
SELECT 
    SUM(supermarket IS NULL OR supermarket = '') AS null_supermarket,
    SUM(prices IS NULL) AS null_prices,
    SUM(prices_unit IS NULL) AS null_prices_unit,
    SUM(unit IS NULL OR unit = '') AS null_unit,
    SUM(names IS NULL OR names = '') AS null_names,
    SUM(date_int IS NULL) AS null_date,
    SUM(category IS NULL OR category = '') AS null_category,
    SUM(own_brand IS NULL OR own_brand = '') AS null_own_brand
FROM supermarket_prices;

-- Date range
SELECT MIN(date_int) AS start_date,
       MAX(date_int) AS end_date
FROM supermarket_prices;

-- Price ranges
SELECT MIN(prices) AS min_price,
       MAX(prices) AS max_price,
       AVG(prices) AS avg_price
FROM supermarket_prices;

-- Distinct own_brand values
SELECT DISTINCT own_brand
FROM supermarket_prices;
