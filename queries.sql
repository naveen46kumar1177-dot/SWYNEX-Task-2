-- Q1: List customers
SELECT * FROM customers ORDER BY customer_id;

-- Q2: Products priced above 500
SELECT product_id, product_name, unit_price FROM products
WHERE unit_price > 500 ORDER BY unit_price DESC;

-- Q3: Orders with customer names
SELECT o.order_id,c.full_name,o.order_date,o.status
FROM orders o JOIN customers c ON c.customer_id=o.customer_id;

-- Q4: Order line details and line totals
SELECT oi.order_id,p.product_name,oi.quantity,oi.unit_price,
       oi.quantity*oi.unit_price AS line_total
FROM order_items oi JOIN products p ON p.product_id=oi.product_id;

-- Q5: Total amount for each order
SELECT o.order_id,c.full_name,
       ROUND(SUM(oi.quantity*oi.unit_price),2) AS order_total
FROM orders o JOIN customers c ON c.customer_id=o.customer_id
JOIN order_items oi ON oi.order_id=o.order_id
GROUP BY o.order_id,c.full_name;

-- Q6: Count orders by status
SELECT status,COUNT(*) AS total_orders FROM orders GROUP BY status;

-- Q7: Customers with more than one order
SELECT c.customer_id,c.full_name,COUNT(o.order_id) AS order_count
FROM customers c JOIN orders o ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.full_name HAVING COUNT(o.order_id)>1;

-- Q8: Products never ordered
SELECT p.product_id,p.product_name FROM products p
LEFT JOIN order_items oi ON oi.product_id=p.product_id
WHERE oi.product_id IS NULL;

-- Q9: Products above average price (subquery)
SELECT product_id,product_name,unit_price FROM products
WHERE unit_price>(SELECT AVG(unit_price) FROM products);

-- Q10: Customer spending, including customers with no orders
SELECT c.customer_id,c.full_name,
COALESCE(ROUND(SUM(oi.quantity*oi.unit_price),2),0) AS total_spent
FROM customers c LEFT JOIN orders o ON o.customer_id=c.customer_id
LEFT JOIN order_items oi ON oi.order_id=o.order_id
GROUP BY c.customer_id,c.full_name ORDER BY total_spent DESC;

-- Q11: Units sold by product
SELECT p.product_id,p.product_name,SUM(oi.quantity) AS units_sold
FROM products p JOIN order_items oi ON oi.product_id=p.product_id
GROUP BY p.product_id,p.product_name ORDER BY units_sold DESC;

-- Q12: Orders in a date range
SELECT * FROM orders
WHERE order_date BETWEEN '2026-12-01' AND '2026-12-31';
