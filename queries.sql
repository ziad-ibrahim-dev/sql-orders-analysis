-- 1. Total spent per customer
SELECT c.name, SUM(o.amount) AS total_spent
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.name ORDER BY total_spent DESC;

-- 2. Customers with no orders (LEFT JOIN + IS NULL)
SELECT c.name FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- 3. Cities with more than 2 orders (GROUP BY + HAVING)
SELECT c.city, COUNT(*) AS orders_count
FROM customers c JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.city HAVING COUNT(*) > 2;

-- 4. Monthly revenue
SELECT strftime('%Y-%m', order_date) AS month, SUM(amount) AS revenue
FROM orders GROUP BY month ORDER BY month;
