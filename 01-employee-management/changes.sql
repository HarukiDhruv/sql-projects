-- Run the entire transaction in one session. Only the demo hire changes.
BEGIN;
INSERT INTO staff.employees
    (id, full_name, email, department_id, manager_id, hired_on, salary, status)
VALUES (101, 'Demo Hire', 'demo@example.com', 1, 1, '2026-06-01', 40000, 'inactive');

UPDATE staff.employees SET status = 'active' WHERE id = 101 RETURNING status;
UPDATE staff.employees SET salary = salary + 2000 WHERE id = 101 RETURNING salary;
UPDATE staff.employees SET status = 'terminated' WHERE id = 101 RETURNING status;
DELETE FROM staff.employees WHERE id = 101 RETURNING full_name;
ROLLBACK;
