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
