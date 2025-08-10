SELECT 
    (e.first_name || ' ' || e.last_name) AS employee_full_name,
    e.title AS employee_title,
    (DATE_PART('year', e.hire_date) - DATE_PART('year', e.birth_date)
     - CASE 
         WHEN TO_CHAR(e.hire_date, 'MMDD') < TO_CHAR(e.birth_date, 'MMDD') THEN 1
         ELSE 0
       END) AS age_at_hire,
    (m.first_name || ' ' || m.last_name) AS manager_full_name,
    m.title AS manager_title
FROM employees e
LEFT JOIN employees m
    ON e.reports_to = m.employee_id
ORDER BY 
    age_at_hire ASC,
    employee_full_name ASC;