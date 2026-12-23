# Employee management

The sample company has 50 employee records. Three employees are inactive and two have left. The remaining 45 account for **₹22,72,000 in monthly payroll**.

## Payroll by department

Query 17 reconciles to query 10. Salaries are whole rupees per month. Only active employees count.

| Department | Active staff | Monthly INR |
| --- | ---: | ---: |
| Sales | 10 | 493,000 |
| Marketing | 10 | 490,000 |
| Engineering | 10 | 481,000 |
| Finance | 8 | 414,000 |
| HR | 7 | 394,000 |
| **Total** | **45** | **2,272,000** |

This snapshot excludes taxes, bonuses and salary history.

## Design decisions

- Each employee belongs to one department. A nullable foreign key links employees to their managers in the same table. A check prevents direct self-management. Longer reporting cycles remain possible.
- A single status column distinguishes active, inactive and terminated employees. Departures can be recorded without deleting the employee.
- Report 17 filters active employees in the left join so departments with no active staff still appear with zero payroll.

## Reproduce the results

Tested with PostgreSQL 19. From this directory, run the following commands against a new database with the default connection settings.

```sh
createdb staff_reports
psql -X -v ON_ERROR_STOP=1 -d staff_reports -f schema.sql -f seed.sql
psql -X -v ON_ERROR_STOP=1 -d staff_reports -f checks.sql -f queries.sql
```

[checks.sql](checks.sql) verifies department count, employee count, reporting lines, active headcount and monthly payroll. All five columns should return true.

[changes.sql](changes.sql) runs a hire, activation, raise and departure in a single transaction. It rolls back at the end to preserve the original dataset.

## Troubleshooting the seed checks

The checks are specific to the untouched sample dataset, not general production constraints. A SQL statement returning `false` (or `NULL`) is not an execution error: `ON_ERROR_STOP=1` only stops on SQL errors, so inspect all five results.

If headcount or payroll differs, use this read-only query to isolate the difference by employment status before changing any data:

```sql
SELECT status, count(*) AS employees, sum(salary) AS monthly_salary_inr
FROM staff.employees
GROUP BY status
ORDER BY status;
```

The original seed contains 45 active, 3 inactive and 2 terminated employees. Only the active group should have a combined monthly salary of 2,272,000 INR. Use a new disposable database when reproducing the original fixture: `schema.sql` creates the schema and `seed.sql` inserts fixed primary keys, so running them twice against the same populated database is not supported.
