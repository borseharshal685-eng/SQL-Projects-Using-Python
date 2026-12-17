-- QuickCart E-commerce Analysis
-- Database: SQLite | Tables: customers, orders, products
-- These standalone queries reflect SQL work in quickcart_analysis.ipynb.

-- 1. Inspect available tables
SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name;

-- 2. Explore distinct customer cities
SELECT DISTINCT city FROM customers ORDER BY city;

-- 3. Find missing customer details
SELECT * FROM customers WHERE age IS NULL OR gender IS NULL;

-- 4. Find invalid order quantities
SELECT * FROM orders WHERE CAST(quantity AS REAL) <= 0;

-- 5. Count customers by city
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- 6. Count orders by payment method
SELECT payment_method, COUNT(*) AS total_orders
FROM orders
GROUP BY payment_method
ORDER BY total_orders DESC;

-- 7. Product count and average price by category
SELECT category, COUNT(*) AS total_products,
       ROUND(AVG(CAST(price AS REAL)), 2) AS average_price
FROM products
GROUP BY category
ORDER BY total_products DESC;

-- 8. Categories with more than three products
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category
HAVING COUNT(*) > 3
ORDER BY total_products DESC;

-- 9. Join orders with customer and product details
SELECT o.order_id, o.order_date, c.customer_name, c.city,
       p.product_name, p.category, o.quantity, p.price,
       o.payment_method, o.order_status
FROM orders AS o
INNER JOIN customers AS c ON c.customer_id = o.customer_id
INNER JOIN products AS p ON p.product_id = o.product_id;

-- 10. Customers with order counts (including customers with no orders)
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;

-- 11. Top five customers by order count
SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers AS c
INNER JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 5;

-- 12. Gross and discounted sales per order
SELECT o.order_id,
       p.price * CAST(o.quantity AS REAL) AS gross_amount,
       COALESCE(CAST(o.discount AS REAL), 0) AS discount_percent,
       (p.price * CAST(o.quantity AS REAL)) *
       (1 - COALESCE(CAST(o.discount AS REAL), 0) / 100.0) AS final_amount
FROM orders AS o
INNER JOIN products AS p ON p.product_id = o.product_id
ORDER BY final_amount DESC;

-- 13. Estimated sales by category
SELECT TRIM(p.category) AS category,
       ROUND(SUM(CAST(o.quantity AS REAL) * CAST(p.price AS REAL) *
       (1 - COALESCE(CAST(o.discount AS REAL), 0) / 100.0)), 2) AS estimated_sales
FROM orders AS o
INNER JOIN products AS p ON p.product_id = o.product_id
GROUP BY TRIM(p.category)
ORDER BY estimated_sales DESC;

-- 14. Monthly gross sales for 2026
SELECT strftime('%Y-%m', o.order_date) AS sales_month,
       ROUND(SUM(CAST(p.price AS REAL) * CAST(o.quantity AS REAL)), 2)
           AS monthly_gross_sales
FROM orders AS o
INNER JOIN products AS p ON p.product_id = o.product_id
WHERE date(o.order_date) >= '2026-01-01'
  AND date(o.order_date) < '2027-01-01'
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY sales_month;

-- 15. Order status summary
SELECT UPPER(TRIM(order_status)) AS status, COUNT(*) AS order_count
FROM orders
GROUP BY UPPER(TRIM(order_status))
ORDER BY order_count DESC;
