WITH sales_data AS (
    SELECT 
        c.category_name,
        e.employee_id,
        e.first_name || ' ' || e.last_name AS full_name,
        SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric AS total_sales_incl_discount
    FROM categories c
    JOIN products p 
        ON c.category_id = p.category_id
    JOIN order_details od 
        ON p.product_id = od.product_id
    JOIN orders o 
        ON od.order_id = o.order_id
    JOIN employees e 
        ON o.employee_id = e.employee_id
    GROUP BY c.category_name, e.employee_id, full_name
),
employee_totals AS (
    SELECT 
        employee_id,
        SUM(total_sales_incl_discount) AS emp_total_sales
    FROM sales_data
    GROUP BY employee_id
),
overall_total AS (
    SELECT 
        SUM(total_sales_incl_discount) AS total_sales_all
    FROM sales_data
)
SELECT 
    sd.category_name,
    sd.full_name,
    ROUND(sd.total_sales_incl_discount, 2) AS total_sales_incl_discount,
    ROUND(sd.total_sales_incl_discount / et.emp_total_sales, 5) AS pct_of_employee_total,
    ROUND(sd.total_sales_incl_discount / ot.total_sales_all, 5) AS pct_of_overall_total
FROM sales_data sd
JOIN employee_totals et 
    ON sd.employee_id = et.employee_id
JOIN overall_total ot 
    ON TRUE
ORDER BY 
    sd.category_name ASC,
    sd.total_sales_incl_discount DESC;