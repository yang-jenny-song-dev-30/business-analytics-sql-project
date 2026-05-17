SELECT
    sr.sales_rep_id,
    sr.rep_name,
    sr.region,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    ) AS sales_rank
FROM sales_reps sr
JOIN orders o
    ON sr.sales_rep_id = o.sales_rep_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY
    sr.sales_rep_id,
    sr.rep_name,
    sr.region
ORDER BY sales_rank;