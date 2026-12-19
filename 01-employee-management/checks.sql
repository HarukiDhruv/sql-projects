-- Every output column should be true on the original dataset.
SELECT (SELECT count(*) FROM staff.departments) = 5 AS departments_ok,
       count(*) = 50 AS employees_ok,
       count(manager_id) = 45 AS reporting_lines_ok,
       count(*) FILTER (WHERE status = 'active') = 45 AS active_ok,
       sum(salary) FILTER (WHERE status = 'active') = 2272000 AS payroll_ok
FROM staff.employees;
