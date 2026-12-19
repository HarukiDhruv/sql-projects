-- 01  Employee directory
SELECT id, full_name, email
FROM staff.employees
ORDER BY id;

-- 02  Active headcount
SELECT count(*)
FROM staff.employees
WHERE status = 'active';

-- 03  Employees on inactive status
SELECT id, full_name
FROM staff.employees
WHERE status = 'inactive'
ORDER BY id;

-- 04  Former employees
SELECT id, full_name
FROM staff.employees
WHERE status = 'terminated'
ORDER BY id;

-- 05  Hires during 2024
SELECT full_name, hired_on
FROM staff.employees
WHERE hired_on BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY hired_on, id;

-- 06  Five most recent hires
SELECT full_name, hired_on
FROM staff.employees
ORDER BY hired_on DESC, id
LIMIT 5;

-- 07  Employees without a manager
SELECT full_name
FROM staff.employees
WHERE manager_id IS NULL
ORDER BY id;

-- 08  Active employees earning at least INR 55000
SELECT full_name, salary
FROM staff.employees
WHERE status = 'active' AND salary >= 55000
ORDER BY salary DESC, id;

-- 09  Headcount by status
SELECT status, count(*)
FROM staff.employees
GROUP BY status
ORDER BY status;

-- 10  Monthly payroll in INR
SELECT sum(salary) AS payroll
FROM staff.employees
WHERE status = 'active';

-- 11  Active salary range
SELECT min(salary), max(salary)
FROM staff.employees
WHERE status = 'active';

-- 12  Average active salary
SELECT round(avg(salary), 2)
FROM staff.employees
WHERE status = 'active';

-- 13  Department directory
SELECT e.full_name, d.name
FROM staff.employees e
JOIN staff.departments d ON d.id = e.department_id
ORDER BY d.name, e.id;

-- 14  Active Finance team
SELECT e.full_name
FROM staff.employees e
JOIN staff.departments d ON d.id = e.department_id
WHERE d.name = 'Finance' AND e.status = 'active'
ORDER BY e.id;

-- 15  Reporting lines including team leads
SELECT e.full_name, m.full_name AS manager
FROM staff.employees e
LEFT JOIN staff.employees m ON m.id = e.manager_id
ORDER BY e.id;

-- 16  Active direct reports per manager
SELECT m.id, m.full_name, count(*) AS reports
FROM staff.employees m
JOIN staff.employees e ON e.manager_id = m.id
WHERE e.status = 'active'
GROUP BY m.id
ORDER BY m.id;

-- 17  Active payroll by department including empty teams
SELECT d.name, count(e.id) AS people, coalesce(sum(e.salary), 0) AS payroll
FROM staff.departments d
LEFT JOIN staff.employees e ON e.department_id = d.id AND e.status = 'active'
GROUP BY d.id
ORDER BY payroll DESC, d.id;

-- 18  Departments with fewer than ten active employees
SELECT d.name, count(e.id) AS people
FROM staff.departments d
LEFT JOIN staff.employees e ON e.department_id = d.id AND e.status = 'active'
GROUP BY d.id
HAVING count(e.id) < 10
ORDER BY d.name;

-- 19  Active employees above the company average
SELECT full_name, salary
FROM staff.employees
WHERE status = 'active' AND salary > (SELECT avg(salary)
FROM staff.employees
WHERE status = 'active')
ORDER BY salary DESC, id;

-- 20  Annual payroll projection at current salaries
SELECT sum(salary) * 12 AS annual_inr
FROM staff.employees
WHERE status = 'active';
