"""SQLAlchemy ORM examples using modern 2.0 session syntax."""

from __future__ import annotations

from typing import Optional

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.database import SessionLocal
from app.models import Department, Employee, Salary


def find_by_name(session: Session, fragment: str) -> list[Employee]:
    statement = (
        select(Employee)
        .where(Employee.name.ilike(f"%{fragment}%"))
        .order_by(Employee.name)
    )
    return list(session.scalars(statement))


def department_counts(session: Session) -> list[tuple[str, int]]:
    statement = (
        select(Department.name, func.count(Employee.id))
        .outerjoin(Employee, Employee.department_id == Department.id)
        .group_by(Department.id, Department.name)
        .order_by(Department.name)
    )
    return [(row.name, row.count) for row in session.execute(statement)]


def update_active_status(session: Session, employee_id: int, is_active: bool) -> Optional[Employee]:
    employee = session.get(Employee, employee_id)
    if employee is None:
        return None
    employee.is_active = is_active
    session.commit()
    session.refresh(employee)
    return employee


def salary_totals(session: Session) -> list[tuple[str, object]]:
    statement = (
        select(
            Employee.name,
            func.max(Salary.basic_salary + Salary.bonus).label("maximum_total"),
        )
        .join(Salary, Salary.employee_id == Employee.id)
        .group_by(Employee.id, Employee.name)
        .order_by(Employee.name)
    )
    return [(row.name, row.maximum_total) for row in session.execute(statement)]


if __name__ == "__main__":
    with SessionLocal() as session:
        print(department_counts(session))
