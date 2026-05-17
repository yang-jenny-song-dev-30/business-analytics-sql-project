SELECT
   c.customer_id,
   c.customer_name,
   COUNT(DISTINCT DATE_FORMAT(o.order_date, '%Y-%m')) AS active_months,
   COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
   ON c.customer_id = o.customer_id
WHERE o.status = 'completed'
GROUP BY
   c.customer_id,
   c.customer_name
HAVING COUNT(DISTINCT DATE_FORMAT(o.order_date, '%Y-%m')) > 1;
