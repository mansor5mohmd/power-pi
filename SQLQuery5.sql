SELECT 
    o.restaurant_id,
    SUM(oi.quantity * oi.price) AS total_sales
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.restaurant_id
ORDER BY total_sales DESC;