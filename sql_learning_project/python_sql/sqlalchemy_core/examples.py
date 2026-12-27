"""SQLAlchemy Core examples using SQLAlchemy 2.0 select syntax."""

import os

from sqlalchemy import MetaData, Table, create_engine, func, select


ENGINE = create_engine(
    f"postgresql+psycopg://{os.getenv('USER', 'postgres')}@/sql_learning_db"
)
METADATA = MetaData()

employees = Table("employees", METADATA, autoload_with=ENGINE)
departments = Table("departments", METADATA, autoload_with=ENGINE)
salaries = Table("salaries", METADATA, autoload_with=ENGINE)


def list_employees() -> list[tuple]:
    statement = (
        select(employees.c.id, employees.c.name, departments.c.name.label("department"))
        .select_from(
            employees.outerjoin(departments, employees.c.department_id == departments.c.id)
        )
        .order_by(employees.c.id)
    )
    with ENGINE.connect() as connection:
        return list(connection.execute(statement).tuples())


def department_totals() -> list[tuple]:
    statement = (
        select(departments.c.name, func.count(employees.c.id).label("employee_count"))
        .select_from(
            departments.outerjoin(employees, employees.c.department_id == departments.c.id)
        )
        .group_by(departments.c.id, departments.c.name)
        .order_by(departments.c.name)
    )
    with ENGINE.connect() as connection:
        return list(connection.execute(statement).tuples())


def latest_salary_by_employee() -> list[tuple]:
    statement = (
        select(employees.c.name, func.max(salaries.c.basic_salary + salaries.c.bonus))
        .join(salaries, salaries.c.employee_id == employees.c.id)
        .group_by(employees.c.id, employees.c.name)
        .order_by(employees.c.name)
    )
    with ENGINE.connect() as connection:
        return list(connection.execute(statement).tuples())


if __name__ == "__main__":
    print(list_employees())
