-- QuickCart SQL analysis examples
-- 1. Orders with customer and product details
SELECT o.order_id, o.order_date, c.customer_name, c.city,
       p.product_name, p.category, o.quantity, p.price,
       o.discount, o.order_status
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN products AS p ON p.product_id = o.product_id;

-- 2. Order count by status (normalizing case and whitespace)
SELECT UPPER(TRIM(order_status)) AS status, COUNT(*) AS order_count
FROM orders
GROUP BY UPPER(TRIM(order_status))
ORDER BY order_count DESC;

-- 3. Estimated sales by product category
SELECT TRIM(p.category) AS category,
       ROUND(SUM(o.quantity * p.price * (1 - COALESCE(o.discount, 0) / 100.0)), 2) AS estimated_sales
FROM orders AS o
JOIN products AS p ON p.product_id = o.product_id
GROUP BY TRIM(p.category)
ORDER BY estimated_sales DESC;

-- 4. Top customers by number of orders
SELECT c.customer_id, c.customer_name, COUNT(*) AS total_orders
FROM customers AS c
JOIN orders AS o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC
LIMIT 10;
