-- Step 3 — Analysis Queries
-- Average price per category
SELECT category,
       ROUND(AVG(prices), 2) AS avg_price,
       MIN(prices) AS min_price,
       MAX(prices) AS max_price
FROM supermarket_prices
GROUP BY category
ORDER BY avg_price DESC;

-- Own-brand vs Branded average price
SELECT own_brand,
       ROUND(AVG(prices), 2) AS avg_price,
       COUNT(*) AS num_products
FROM supermarket_prices
GROUP BY own_brand;

-- Top 10 most expensive products
SELECT names, category, prices
FROM supermarket_prices
ORDER BY prices DESC
LIMIT 10;

-- Number of products per category
SELECT category, COUNT(*) AS num_products
FROM supermarket_prices
GROUP BY category
ORDER BY num_products DESC;

-- Average unit price per category
SELECT category,
       ROUND(AVG(prices_unit), 2) AS avg_unit_price
FROM supermarket_prices
GROUP BY category
ORDER BY avg_unit_price DESC;

-- Cheapest and most expensive product per category
SELECT category,
       MIN(prices) AS min_price,
       MAX(prices) AS max_price
FROM supermarket_prices
GROUP BY category;

-- Count of own-brand products per category
SELECT category,
       own_brand,
       COUNT(*) AS num_products
FROM supermarket_prices
GROUP BY category, own_brand
ORDER BY category, own_brand;

-- Price trend over time (monthly)
SELECT LEFT(date_int, 6) AS yearmonth,
       ROUND(AVG(prices), 2) AS avg_price
FROM supermarket_prices
GROUP BY yearmonth
ORDER BY yearmonth;