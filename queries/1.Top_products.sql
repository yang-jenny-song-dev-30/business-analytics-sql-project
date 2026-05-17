SELECT
p.product_id,
p.product_name,
p.category,
SUM(oi.quantity) AS total_quantity_sold,
SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
JOIN orders o
ON oi.order_id = o.order_id
WHERE o.status = 'completed'
GROUP BY
p.product_id,
p.product_name,
p.category
ORDER BY total_revenue DESC; 
