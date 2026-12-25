PRAGMA foreign_keys = ON;
-- Expected: no rows
PRAGMA foreign_key_check;

-- Expected: no rows
SELECT email,COUNT(*) FROM customers GROUP BY email HAVING COUNT(*)>1;

-- Expected: no rows
SELECT * FROM order_items WHERE quantity<=0 OR unit_price<0;

-- Recalculate order totals for review
SELECT order_id,ROUND(SUM(quantity*unit_price),2) AS calculated_total
FROM order_items GROUP BY order_id ORDER BY order_id;

-- Table row counts
SELECT 'customers' AS table_name,COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products',COUNT(*) FROM products
UNION ALL SELECT 'orders',COUNT(*) FROM orders
UNION ALL SELECT 'order_items',COUNT(*) FROM order_items;
