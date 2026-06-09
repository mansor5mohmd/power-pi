SELECT 
    order_id,
    SUM(quantity * price) AS order_total
FROM order_items
GROUP BY order_id
ORDER BY order_total DESC;