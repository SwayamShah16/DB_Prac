# DB_Prac

## Description

This repository is used for uploading SQL and PL/SQL files created for database design using Oracle APEX. The scripts can include table definitions, constraints, relationships, sequences, procedures, functions, triggers, and other database objects.

## SQL and PL/SQL: what is the difference?

| SQL | PL/SQL |
| --- | --- |
| A declarative language for querying and changing database data and objects. | Oracle's procedural extension to SQL, used to combine SQL with variables, conditions, loops, and exception handling. |
| Statements such as `SELECT`, `INSERT`, `UPDATE`, and `DELETE` are usually executed individually. | Code runs in a `BEGIN ... END;` block, procedure, function, or trigger. |
| Describes what data operation to perform. | Describes a sequence of steps and can run SQL statements as part of that logic. |

SQL and PL/SQL work together: PL/SQL does not replace SQL; it lets you control and reuse SQL operations.

## Basic SQL command groups

| Group | Purpose | Common commands |
| --- | --- | --- |
| DDL (Data Definition Language) | Define or change database objects. | `CREATE`, `ALTER`, `DROP`, `TRUNCATE` |
| DML (Data Manipulation Language) | Add or change table rows. | `INSERT`, `UPDATE`, `DELETE`, `MERGE` |
| DQL (Data Query Language) | Retrieve data. | `SELECT` |
| TCL (Transaction Control Language) | Manage transactions. | `COMMIT`, `ROLLBACK`, `SAVEPOINT` |
| DCL (Data Control Language) | Manage privileges. | `GRANT`, `REVOKE` |

In Oracle, `TRUNCATE` is DDL and commits implicitly; it cannot be undone with `ROLLBACK`. `DELETE` removes rows and can be rolled back before commit.

## SQL clauses

A typical query is written in this order:

```sql
SELECT department_id, COUNT(*) AS employee_count
FROM employees
WHERE status = 'ACTIVE'
GROUP BY department_id
HAVING COUNT(*) > 2
ORDER BY employee_count DESC;
```

- `SELECT` chooses columns or expressions; `DISTINCT` removes duplicate result rows.
- `FROM` identifies the source table(s) or view(s).
- `WHERE` filters individual rows before grouping.
- `GROUP BY` forms groups for aggregate calculations.
- `HAVING` filters groups after aggregation.
- `ORDER BY` sorts the final result; `ASC` is ascending and `DESC` is descending.
- `JOIN` combines related rows from multiple sources.

Logical processing is broadly `FROM`/`JOIN`, `WHERE`, `GROUP BY`, `HAVING`, `SELECT`, then `ORDER BY`—which is why a select-list alias generally cannot be used in `WHERE`.

## Functions: aggregate vs scalar

**Aggregate functions** calculate one result per group of rows (or one result for the whole result set when there is no `GROUP BY`). Common examples: `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`. Except for `COUNT(*)`, they generally ignore `NULL` values. Use `GROUP BY` to get a result for each group, and `HAVING` to filter those groups.

**Scalar (single-row) functions** return a value for each input row and can usually be used in `SELECT`, `WHERE`, or `ORDER BY`. Examples include `UPPER(name)`, `LOWER(name)`, `LENGTH(name)`, `ROUND(amount, 2)`, `NVL(commission, 0)`, and `TO_CHAR(hire_date, 'YYYY-MM-DD')`. Oracle-specific null-handling alternatives include `NVL` and `COALESCE`.

## Joins

Joins combine rows according to a related-column condition.

- `INNER JOIN`: only matching rows from both sides.
- `LEFT OUTER JOIN`: every left-side row, plus matching right-side rows; unmatched right-side columns are `NULL`.
- `RIGHT OUTER JOIN`: every right-side row, plus matches from the left.
- `FULL OUTER JOIN`: all rows from both sides; unmatched columns are `NULL`.
- `CROSS JOIN`: every combination of rows from both sides.
- Self-join: a table joined to itself using aliases, for example to relate employees to managers.

```sql
SELECT e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON d.department_id = e.department_id;
```

Use explicit `JOIN ... ON` syntax to make join conditions clear. Conditions in `ON` determine matching; conditions in `WHERE` filter the joined result and can remove unmatched rows from an outer join.

## Subqueries

A subquery is a query nested inside another SQL statement. It can return one value, one or more rows, or a derived table, depending on how it is used.

```sql
SELECT employee_name
FROM employees
WHERE department_id IN (
  SELECT department_id FROM departments WHERE location_id = 10
);
```

- Scalar subquery: returns a single value; in Oracle it must return at most one row.
- Multi-row subquery: commonly used with `IN`, `ANY`, or `ALL`.
- Correlated subquery: refers to a row from the outer query and is evaluated in that context.
- `EXISTS` checks whether a subquery returns any rows.

## Constraints

Constraints enforce data rules and help preserve integrity. Define them in `CREATE TABLE` or add them later with `ALTER TABLE`.

- `NOT NULL`: a column must have a value.
- `UNIQUE`: values must be unique (Oracle permits nulls in a unique key, subject to Oracle's constraint rules).
- `PRIMARY KEY`: uniquely identifies each row; combines uniqueness and non-null requirements.
- `FOREIGN KEY`: requires a value to match a referenced key (or be null, unless separately prohibited); protects relationships between tables.
- `CHECK`: requires a condition to be true for each row.

Example: `CONSTRAINT fk_emp_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)`.

## PL/SQL basics

A PL/SQL anonymous block has an optional declaration section, a required executable section, and an optional exception section:

```sql
DECLARE
  v_count NUMBER;
BEGIN
  SELECT COUNT(*) INTO v_count FROM employees;
  DBMS_OUTPUT.PUT_LINE('Employees: ' || v_count);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('No employee found');
END;
/
```

- `DECLARE` defines local variables and cursors (optional).
- `BEGIN ... END` contains executable statements (required).
- `EXCEPTION` handles errors (optional).
- `/` is a SQL*Plus/SQLcl script delimiter that executes the completed block; it is not part of PL/SQL syntax itself.

### Procedures, functions, and triggers

- **Procedure:** a named, reusable PL/SQL program unit for performing an action. It can accept `IN`, `OUT`, or `IN OUT` parameters and does not have to return a value.
- **Function:** a named program unit that returns a value with `RETURN`; it can be used in expressions when its usage is permitted.
- **Trigger:** a PL/SQL program unit that the database fires automatically when a specified event occurs, such as a table `INSERT`, `UPDATE`, or `DELETE`. Triggers may be row-level (`FOR EACH ROW`) or statement-level. Use them carefully because their side effects are implicit.

```sql
CREATE OR REPLACE PROCEDURE raise_salary (
  p_employee_id IN employees.employee_id%TYPE,
  p_amount      IN NUMBER
) AS
BEGIN
  UPDATE employees
  SET salary = salary + p_amount
  WHERE employee_id = p_employee_id;
END;
/
```

Use SQL for direct data definition, querying, and changes. Use PL/SQL when the task needs procedural control flow, reusable database logic, or automatic event-driven behavior.
