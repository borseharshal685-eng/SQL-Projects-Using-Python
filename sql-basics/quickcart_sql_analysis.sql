-- QuickCart SQL Practice and Analysis
-- SQLite | Source: quickcart_analysis.ipynb
-- Tables used: customers, orders, products

-- A. DATA EXPLORATION
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name;
SELECT * FROM customers LIMIT 10;
SELECT * FROM orders LIMIT 10;
SELECT * FROM products LIMIT 10;
SELECT DISTINCT city FROM customers ORDER BY city;
SELECT DISTINCT category FROM products ORDER BY category;

-- B. DATA QUALITY CHECKS
SELECT * FROM customers WHERE age IS NULL;
SELECT * FROM customers WHERE gender IS NULL;
SELECT * FROM orders WHERE discount IS NULL;
SELECT * FROM orders WHERE CAST(quantity AS REAL) <= 0;

-- C. FILTERING AND SORTING
SELECT * FROM customers WHERE state = 'Maharashtra';
SELECT * FROM customers WHERE CAST(age AS REAL) > 30;
SELECT * FROM products WHERE category = 'Electronics';
SELECT * FROM products ORDER BY CAST(price AS REAL) DESC LIMIT 5;
SELECT * FROM orders WHERE order_status = 'Completed';
SELECT * FROM orders WHERE CAST(quantity AS REAL) > 2;

-- D. AGGREGATION AND GROUPING
SELECT COUNT(*) AS total_customers FROM customers;
SELECT AVG(CAST(price AS REAL)) AS average_price FROM products;
SELECT MAX(CAST(price AS REAL)) AS highest_price,
       MIN(CAST(price AS REAL)) AS lowest_price
FROM products;
SELECT SUM(CAST(quantity AS REAL)) AS total_quantity FROM orders;
SELECT order_status, COUNT(*) AS total_orders
FROM orders GROUP BY order_status ORDER BY total_orders DESC;
SELECT category, COUNT(*) AS total_products
FROM products GROUP BY category;
SELECT category, COUNT(*) AS total_products
FROM products GROUP BY category HAVING COUNT(*) > 3;

-- E. JOINS
SELECT o.order_id, c.customer_name
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id;

SELECT o.order_id, p.product_name, o.quantity
FROM orders AS o
INNER JOIN products AS p ON o.product_id = p.product_id;

SELECT o.order_id, o.order_date, c.customer_name, c.city,
       p.product_name, p.category, o.quantity, p.price
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN products AS p ON o.product_id = p.product_id;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 5;

-- F. SALES ANALYSIS
SELECT o.order_id, p.price * CAST(o.quantity AS REAL) AS gross_amount
FROM orders AS o
INNER JOIN products AS p ON o.product_id = p.product_id;

SELECT o.order_id,
       (p.price * CAST(o.quantity AS REAL)) *
       (1 - COALESCE(CAST(o.discount AS REAL), 0) / 100.0) AS final_amount
FROM orders AS o
INNER JOIN products AS p ON o.product_id = p.product_id;

SELECT p.category,
       ROUND(SUM(CAST(p.price AS REAL) * CAST(o.quantity AS REAL) *
       (1 - COALESCE(CAST(o.discount AS REAL), 0) / 100.0)), 2) AS estimated_sales
FROM orders AS o
INNER JOIN products AS p ON o.product_id = p.product_id
GROUP BY p.category
ORDER BY estimated_sales DESC;

SELECT strftime('%Y-%m', o.order_date) AS sales_month,
       ROUND(SUM(CAST(p.price AS REAL) * CAST(o.quantity AS REAL)), 2)
       AS monthly_gross_sales
FROM orders AS o
INNER JOIN products AS p ON o.product_id = p.product_id
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY sales_month;

-- G. DATA MODIFICATION EXAMPLE FROM NOTEBOOK
CREATE TABLE IF NOT EXISTS analysis_notes (
    note_id INTEGER PRIMARY KEY AUTOINCREMENT,
    note_text TEXT NOT NULL
);

INSERT INTO analysis_notes (note_text)
VALUES ('Missing discount values are treated as 0 percent for this analysis.');

SELECT * FROM analysis_notes;

UPDATE analysis_notes
SET note_text = 'Assumption: missing discount means 0%; confirm with business owner.'
WHERE note_id = 1;

-- Review the target row before running a DELETE statement.
-- DELETE FROM analysis_notes WHERE note_id = 1;
-- Save pending changes from the Python SQLite connection with conn.commit().
