# SQL Employee Learning Project

A complete PostgreSQL and Python employee-management learning environment based on the public `Gowthami-LP/employee-management-system` domain. The original concepts used here are departments, employees, salary history, attendance, and leave-oriented HR data. Projects, roles, managers, project assignments, JSONB profiles, and this teaching structure are original additions.

## Prerequisites

- PostgreSQL 14 or newer
- pgAdmin 4, optional
- Python 3.10 or newer
- macOS, Linux, or Windows

## PostgreSQL Setup

```sql
CREATE DATABASE sql_learning_db;
```

On macOS or Linux, if your local PostgreSQL role has a password, copy `.env.example` to `.env` and set `DATABASE_URL`.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
cp .env.example .env
```

Apply scripts from the project root:

```bash
createdb sql_learning_db 2>/dev/null || true
psql -v ON_ERROR_STOP=1 -d sql_learning_db -f database/02_create_tables.sql
psql -v ON_ERROR_STOP=1 -d sql_learning_db -f database/03_insert_data.sql
psql -v ON_ERROR_STOP=1 -d sql_learning_db -f database/04_constraints.sql
psql -v ON_ERROR_STOP=1 -d sql_learning_db -f database/05_views.sql
```

The scripts use `\c sql_learning_db`, so pgAdmin users should connect to `sql_learning_db` and execute files 02 through 05 in order.

## Verify the Database

```sql
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM employee_projects;
SELECT * FROM employee_department_view;
SELECT * FROM department_employee_summary;
REFRESH MATERIALIZED VIEW department_salary_summary;
SELECT * FROM department_salary_summary;
```

The seed data contains 6 departments, 15 employees, 5 projects, and 12 project assignments.

## Run Python Examples

```bash
python -m python_sql.raw_sql.examples
python -m python_sql.sqlalchemy_core.examples
python -m python_sql.sqlalchemy_orm.examples
```

## Learning Sequence

1. `sql/01_fundamentals`
2. `sql/02_ddl`
3. `sql/03_dml`
4. `sql/04_select`
5. `sql/05_operators`
6. `sql/06_aggregate_functions`
7. `sql/07_group_by_having`
8. `sql/08_subqueries`
9. `sql/09_joins`
10. `sql/10_views`
11. `python_sql/raw_sql`
12. `python_sql/sqlalchemy_core`
13. `python_sql/sqlalchemy_orm`
14. `exercises`

## Database Relationships

```text
departments 1 ─── * employees
roles       1 ─── * employees
employees   1 ─── * employees  (manager_id)
employees   1 ─── * salaries
employees   1 ─── * attendance
employees   * ─── * projects through employee_projects
```

## SQL vs Python

| Operation | PostgreSQL SQL | psycopg | SQLAlchemy |
|---|---|---|---|
| Filter | `WHERE name ILIKE %s` | `cursor.execute(..., params)` | `where(Employee.name.ilike(...))` |
| Select | `SELECT` | `fetchone/fetchmany/fetchall` | `session.scalars(select(...))` |
| Insert | `INSERT ... RETURNING` | parameterized execute | `session.add(...)` |
| Update | `UPDATE ... WHERE` | parameterized execute | assign attributes, commit |
| Join | `INNER/LEFT JOIN` | write SQL text | `join()` or `outerjoin()` |
| Aggregate | `COUNT`, `SUM`, `AVG` | SQL text | `func.count`, `func.sum`, `func.avg` |

## Security and Transaction Rules

- Always use placeholders or SQLAlchemy expressions for user-provided values.
- Never place passwords or secrets in SQL or Python source.
- Commit only after all related operations succeed.
- Roll back on exceptions.
- Add `WHERE` to every update or delete when targeting one or more rows.

## Folder Map

- `database/`: database creation, DDL, seed data, constraints, and views
- `sql/`: curriculum scripts
- `python_sql/`: psycopg, SQLAlchemy Core, and ORM examples
- `app/`: SQLAlchemy configuration and models
- `exercises/`: progressive practice
- `documentation/`: focused concept guides
