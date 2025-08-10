SELECT 
    p.product_name,
    ROUND(p.unit_price::numeric, 2) AS current_unit_price,
    ROUND(initial.initial_unit_price::numeric, 2) AS initial_unit_price,
    ROUND(((p.unit_price - initial.initial_unit_price) / initial.initial_unit_price) * 100)::int AS percentage_increase
FROM products p
JOIN (
   
    SELECT 
        od.product_id,
        MIN(od.unit_price) AS initial_unit_price
    FROM order_details od
    GROUP BY od.product_id
) AS initial 
    ON p.product_id = initial.product_id
WHERE ((p.unit_price - initial.initial_unit_price) / initial.initial_unit_price) * 100 < 20
   OR ((p.unit_price - initial.initial_unit_price) / initial.initial_unit_price) * 100 > 30
ORDER BY percentage_increase ASC;