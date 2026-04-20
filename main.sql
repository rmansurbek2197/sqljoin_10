SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA'
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics'
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics' AND o.order_date > '2020-01-01'
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics' AND o.order_date > '2020-01-01' AND c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'USA')
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics' AND o.order_date > '2020-01-01' AND c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'USA')
AND p.product_name IN (SELECT product_name FROM products WHERE category = 'Electronics')
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics' AND o.order_date > '2020-01-01' AND c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'USA')
AND p.product_name IN (SELECT product_name FROM products WHERE category = 'Electronics')
AND o.order_id IN (SELECT order_id FROM orders WHERE customer_id = c.customer_id)
GROUP BY c.customer_name
ORDER BY total_spent DESC;

SELECT c.customer_name, SUM(oi.quantity * p.unit_price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE c.country = 'USA' AND p.category = 'Electronics' AND o.order_date > '2020-01-01' AND c.customer_id IN (SELECT customer_id FROM customers WHERE country = 'USA')
AND p.product_name IN (SELECT product_name FROM products WHERE category = 'Electronics')
AND o.order_id IN (SELECT order_id FROM orders WHERE customer_id = c.customer_id)
AND c.customer_id NOT IN (SELECT customer_id FROM customers WHERE country = 'Canada')
GROUP BY c.customer_name
ORDER BY total_spent DESC;