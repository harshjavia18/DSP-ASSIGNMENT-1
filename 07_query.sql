WITH supplier_regions AS (
    SELECT 
        s.supplier_id,
        CASE
            WHEN s.country IN ('USA', 'Canada', 'Brazil', 'Argentina', 'Mexico') THEN 'America'
            WHEN s.country IN (
                'UK', 'Germany', 'France', 'Spain', 'Italy', 'Norway', 
                'Sweden', 'Denmark', 'Finland', 'Austria', 'Belgium', 
                'Switzerland', 'Poland'
            ) THEN 'Europe'
            ELSE 'Asia-Pacific'
        END AS supplier_region
    FROM suppliers s
)
SELECT 
    sr.supplier_region,
    c.category_name,
    COALESCE(SUM(p.unit_in_stock), 0) AS total_units_in_stock,
    COALESCE(SUM(p.unit_on_order), 0) AS total_units_on_order,
    COALESCE(SUM(p.reorder_level), 0) AS total_reorder_level
FROM categories c
JOIN products p 
    ON c.category_id = p.category_id
JOIN supplier_regions sr
    ON p.supplier_id = sr.supplier_id
GROUP BY 
    sr.supplier_region,
    c.category_name
ORDER BY 
    c.category_name,
    sr.supplier_region,
    total_reorder_level;