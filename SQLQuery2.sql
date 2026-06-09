SELECT *
FROM customers_medium;

SELECT *
FROM [order_items (2)];

select status, count (*) as total_orders
from orders_medium
group by status
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'orders_medium';
EXEC sp_rename 'dbo.customers_medium', 'customers';
EXEC sp_rename 'dbo.orders_medium', 'orders';
EXEC sp_rename 'dbo.[order_items (2)]', 'order_items';
SELECT customer_id, COUNT(*) AS duplicates_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;
SELECT order_id, COUNT(*) AS duplicates_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1
USE Resturnt;

ALTER TABLE orders
ADD CONSTRAINT PK_orders PRIMARY KEY (order_id);
ALTER TABLE order_items
ADD CONSTRAINT PK_order_items PRIMARY KEY (order_id, item_id);
ALTER TABLE orders
ADD CONSTRAINT FK_orders_customers
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);
ALTER TABLE order_items
ADD CONSTRAINT FK_order_items_menu_items
FOREIGN KEY (item_id)
REFERENCES menu_items(item_id);

ALTER TABLE order_items
ADD CONSTRAINT FK_order_items_orders
FOREIGN KEY (order_id)
REFERENCES orders(order_id);
SELECT 
    o.order_id,
    c.city,
    o.status,
    SUM(oi.quantity * oi.price) AS total_price
FROM orders o
JOIN customers c
ON o.customer_id = c.customer_id
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.order_id, c.city, o.status
ORDER BY total_price DESC;