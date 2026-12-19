# Employee management

How many employees are on payroll, and what does each department spend per month?
The sample includes former staff, so counting every record overstates headcount.

## Run locally

Use a fresh practice database in PostgreSQL. Open the files in a connected SQL editor and run them in this order. Tested with PostgreSQL 19.

1. [schema.sql](schema.sql) creates the staff schema and two tables. Run once.
2. [seed.sql](seed.sql) inserts five departments and 50 fictional employees. Run once.
3. [checks.sql](checks.sql) should return five true values.
4. [queries.sql](queries.sql) contains 20 reports. Select one statement at a time.
5. [changes.sql](changes.sql) simulates a hire, raise and departure. Run the whole file in a fresh session. It rolls back its changes.

## Monthly payroll

Query 17 reconciles to query 10. Salaries are whole rupees per month. Only active employees count.

| Department | Active staff | Monthly INR |
| --- | ---: | ---: |
| Sales | 10 | 493,000 |
| Marketing | 10 | 490,000 |
| Engineering | 10 | 481,000 |
| Finance | 8 | 414,000 |
| HR | 7 | 394,000 |
| **Total** | **45** | **2,272,000** |

This snapshot excludes taxes, bonuses and salary history. The manager constraint blocks direct self-management but cannot detect longer cycles.

[Query notes](LEARNING.md) � [Practice questions](exercises.sql)
