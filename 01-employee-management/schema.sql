BEGIN;
CREATE SCHEMA staff;
CREATE TABLE staff.departments (
    id integer PRIMARY KEY,
    name text NOT NULL UNIQUE
);

CREATE TABLE staff.employees (
    id integer PRIMARY KEY,
    full_name text NOT NULL,
    email text NOT NULL UNIQUE,
    department_id integer NOT NULL REFERENCES staff.departments(id),
    manager_id integer REFERENCES staff.employees(id),
    hired_on date NOT NULL,
    salary integer NOT NULL CHECK (salary > 0),
    status text NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'inactive', 'terminated')),
    CHECK (manager_id <> id)
);
COMMIT;
