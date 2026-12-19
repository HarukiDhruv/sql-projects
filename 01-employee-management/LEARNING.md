# Reading the reports

Start with employee 6. Look up department 1 in departments, then employee 1 in employees. These are two separate relationships even though the numbers match.

- Query 09 groups all records by status. The three inactive and two terminated records explain the gap between 50 rows and 45 people on payroll.
- Query 15 reads employees twice. The alias e represents a worker and m represents their manager. A left join keeps the five leads whose manager ID is null.
- Query 17 starts with departments. Filtering status in ON keeps departments with no active employees. COUNT(e.id) ignores empty matches and COALESCE turns a missing sum into zero.
- Query 18 uses HAVING to test the size of each group after aggregation.

Before any UPDATE, run a SELECT with the same WHERE clause. Check the ID and row count. RETURNING displays the affected rows before the transaction ends.
