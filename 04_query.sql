SELECT 
    DATE_TRUNC('month', order_date)::date AS year_month,
    COUNT(order_id) AS total_orders,
    ROUND(SUM(freight)::numeric, 0) AS total_freight
FROM orders
WHERE order_date BETWEEN '1997-01-01' AND '1998-12-31'
GROUP BY year_month
HAVING COUNT(order_id) > 35
ORDER BY total_freight DESC;