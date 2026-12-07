-- Week-3 Assessment - SQL foundations
 
-- Section A — Theory
-- A1. In MySQL, what is the relationship between a schema and a database?

-- a) Schema is a group of databases
-- b) Database is a group of schemas
-- c) Schema and database are the same thing in MySQL
-- d) Schema is a virtual view of a database

-- Your answer: C
-- schema and database are same thing

-- A2. Which SQL command family does TRUNCATE TABLE belong to?

-- a) DML (Data Manipulation Language)
-- b) DDL (Data Definition Language)
-- c) DQL (Data Query Language)
-- d) DCL (Data Control Language)

-- Your answer: B

-- A3. You are designing a table to store product prices for an e-commerce site (e.g. ₹299.50, ₹79,999.00). Which data type is the most appropriate?

-- a) FLOAT
-- b) DECIMAL
-- c) VARCHAR
-- d) INT

-- Your answer: B
-- decimal for storing

-- A4. You try to INSERT a row into an orders table with a customer_id that doesn't exist in the customers table. There is a foreign key constraint. What happens?

-- a) The row is inserted with NULL for customer_id
-- b) The row is inserted and a warning is logged
-- c) The INSERT fails with a foreign key constraint error
-- d) The row is inserted but marked as invalid

-- Your answer: C

-- A5. Which of the following statements is TRUE about WHERE vs HAVING?

-- a) WHERE and HAVING can be used interchangeably
-- b) WHERE filters individual rows before aggregation; HAVING filters groups after aggregation
-- c) HAVING is used for row-level filtering; WHERE is used for group filtering
-- d) HAVING is faster than WHERE

-- Your answer: B

-- A6. What is the result of the query:

-- {SELECT * FROM products WHERE avg_rating = NULL;}

-- a) Returns all rows where avg_rating is NULL
-- b) Returns all rows where avg_rating is NOT NULL
-- c) Returns 0 rows (no rows match)
-- d) Throws a syntax error

-- Your answer: C
-- beacuse NULL is checked using IS NULL

-- A7. What is the difference between COUNT(*) and COUNT(column_name)?

-- a) They are identical
-- b) COUNT() counts all rows; COUNT(column_name) counts only non-NULL values in that column
-- c) COUNT() is faster but less accurate
-- d) COUNT(column_name) returns only distinct values

-- Your answer: B

-- A8. Which command permanently removes an entire table (both structure and data), and CANNOT be undone by ROLLBACK?

-- a) DELETE FROM table_name
-- b) TRUNCATE TABLE table_name
-- c) DROP TABLE table_name
-- d) REMOVE TABLE table_name

-- Your answer: C

-- Section B — Output Prediction

-- B1)What does this query return?
SELECT COUNT(*)
FROM products
WHERE category = 'Electronics';

-- Your answer : 8

-- B2)How many rows does this query return?
SELECT *
FROM products
WHERE price BETWEEN 1000 AND 3000;

-- Your answer : 11

-- B3) What is the output of this query?
SELECT product_name FROM products
WHERE category = 'Books' AND price < 400
ORDER BY price DESC
LIMIT 1;

-- Your answer : The Silent Patient — ₹399


-- B4)How many rows does this query return?
SELECT * FROM products WHERE avg_rating IS NULL;

-- Your answer : 3 rows
-- OnePlus Nord Buds 2
-- Fabindia Cotton Kurti
-- IKEA Study Table

-- All have avg_rating = NULL.


-- B5. What single value does this query return?
SELECT MAX(price) FROM products WHERE category = 'Books';

-- Your answer : ₹499.00 — Sapiens

-- B6. What does this query return?
SELECT category, COUNT(*) FROM products
WHERE is_active = TRUE
GROUP BY category
HAVING COUNT(*) > 4;

-- Your answer :
-- | Category    | Count |
-- | Electronics |   7   |
-- | Apparel     |   6   |
-- | Home        |   5   |

-- B7. What does the output look like?
SELECT product_name,
 CASE
 WHEN price < 500 THEN 'Budget'
 WHEN price < 5000 THEN 'Mid'
 ELSE 'Premium'
 END AS tier
FROM products WHERE category = 'Beauty';

-- Your answer :
-- | Product                  | Tier   |
-- | Nykaa Matte Lipstick     | Mid    |
-- | Lakme Eye Liner          | Budget |
-- | Mamaearth Face Wash      | Budget |
-- | WOW Skin Vitamin C Serum | Mid    |


-- B8. What does this query return?
SELECT product_name, COALESCE(avg_rating, 0) AS rating
FROM products
WHERE stock_quantity = 0;

-- Your answer : 

--  Product                   Rating 
--  JBL Flip 6 Speaker          4.30 
--  WOW Skin Vitamin C Serum    4.50 

-- Section C — Applied SQL

-- C1. Display all products with all columns
-- for display all we use SELECT
SELECT *
FROM products;


-- C2. Display the product name and price of all Books.
SELECT product_name, price
FROM products
WHERE category = 'Books';


-- C3 .Display all products priced above ₹10,000, from highest price to lowest.
-- WHERE should be used 
SELECT *
FROM products
WHERE price > 10000
ORDER BY price DESC;

-- C4 .Display the top 5 most expensive Electronics products with product name and price.
SELECT product_name, price
FROM products
WHERE category = 'Electronics'
ORDER BY price DESC
LIMIT 5;

-- C5 .Display products belonging to Electronics or Apparel using IN.
SELECT *
FROM products
WHERE category IN ('Electronics', 'Apparel');

-- C6 .Display products priced between ₹500 and ₹2,000 inclusive.
SELECT *
FROM products
WHERE price BETWEEN 500 AND 2000;

-- C7 .Display products whose name contains the word 'Watch'.
SELECT *
FROM products
WHERE product_name LIKE '%Watch%';

-- C8 .Display products whose brand starts with 'S'.
-- to find beginning like can be used
SELECT *
FROM products
WHERE brand LIKE 'S%';

-- C9 .Display all unique product categories.
SELECT DISTINCT category
FROM products;

-- C10 .Find the total number of products.
SELECT COUNT(*) AS total_products
FROM products;

-- C11. Find the average price of Books.
SELECT AVG(price) AS average_book_price
FROM products
WHERE category = 'Books';

-- C12. Find the maximum and minimum price across all products.
SELECT MAX(price) AS maximum_price,
       MIN(price) AS minimum_price
FROM products;

-- C13. Count the number of products in each category.
SELECT category, COUNT(*) AS product_count
FROM products
GROUP BY category;

-- C14. Find the total stock quantity for each category.
SELECT category, SUM(stock_quantity) AS total_stock
FROM products
GROUP BY category;

 -- C15.Find the average price for each category and sort by average price descending.
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
ORDER BY average_price DESC;

-- C16. Find the product count and average price for each brand, showing only brands with more than 1 product.
SELECT brand,
       COUNT(*) AS product_count,
       AVG(price) AS average_price
FROM products
GROUP BY brand
HAVING COUNT(*) > 1;


-- C17. Find categories having more than 4 active products.
SELECT category, COUNT(*) AS active_product_count
FROM products
WHERE is_active = TRUE
GROUP BY category
HAVING COUNT(*) > 4;


-- C18. Display the 3 most expensive products overall.
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 3;


-- C19. Find categories where the average product price is greater than ₹2,000.
SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 2000;


-- C20. Display products with missing average ratings.
SELECT *
FROM products
WHERE avg_rating IS NULL;


-- C21. Display product name and rating. If rating is NULL, display 'New Launch'.
SELECT product_name,
       COALESCE(CAST(avg_rating AS CHAR), 'New Launch') AS rating
FROM products;


-- C22. Create a price tier:

-- Budget if price < ₹1,000
-- Mid if price < ₹10,000
-- Premium if price ≥ ₹10,000

SELECT product_name,
       price,
       CASE
           WHEN price < 1000 THEN 'Budget'
           WHEN price < 10000 THEN 'Mid'
           ELSE 'Premium'
       END AS price_tier
FROM products;


-- C23. For each category, show total product count and number of Premium products.
SELECT category,
       COUNT(*) AS total_products,
       SUM(CASE
               WHEN price >= 10000 THEN 1
               ELSE 0
           END) AS premium_products
FROM products
GROUP BY category;


-- C24. For each category with at least 3 products, show total products, active products, average price, and category tier. Sort by average price descending.
-- Gives complete summary of each
SELECT category,
       COUNT(*) AS total_products,
       SUM(CASE WHEN is_active = TRUE THEN 1 ELSE 0 END) AS active_products, AVG(price) AS average_price,
       CASE
           WHEN AVG(price) < 1500 THEN 'Cheap '
           WHEN AVG(price) < 10000 THEN 'Standard '
           ELSE 'Luxury '
       END AS category_tier
FROM products
GROUP BY category
HAVING COUNT(*) >= 3
ORDER BY average_price DESC;


