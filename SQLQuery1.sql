create database Restrunt 
use Restrunt
SELECT *
FROM customers;
USE Restrunt;

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE';
WITH cte AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY customer_id
               ORDER BY customer_id
           ) AS rn
    FROM customers
)
DELETE FROM cte
WHERE rn > 1;
SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*)
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT item_id, COUNT(*)
FROM menu_items
GROUP BY item_id
HAVING COUNT(*) > 1;

SELECT order_id, item_id, COUNT(*)
FROM order_items
GROUP BY order_id, item_id
HAVING COUNT(*) > 1;
USE Resturnt;

ALTER TABLE customers
ADD CONSTRAINT PK_customers PRIMARY KEY (customer_id);