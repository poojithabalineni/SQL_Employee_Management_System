from __future__ import annotations

from datetime import date, datetime
from decimal import Decimal
from typing import Optional

from sqlalchemy import (
    JSON,
    CheckConstraint,
    Date,
    DateTime,
    ForeignKey,
    Numeric,
    SmallInteger,
    String,
    UniqueConstraint,
)
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column, relationship


class Base(DeclarativeBase):
    pass


class Department(Base):
    __tablename__ = "departments"

    id: Mapped[int] = mapped_column(primary_key=True)
    name: Mapped[str] = mapped_column(String(100), unique=True)
    location: Mapped[Optional[str]] = mapped_column(String(100))
    created_at: Mapped[datetime] = mapped_column(DateTime(timezone=True))

    employees: Mapped[list["Employee"]] = relationship(back_populates="department")


class Role(Base):
    __tablename__ = "roles"

    id: Mapped[int] = mapped_column(primary_key=True)
    title: Mapped[str] = mapped_column(String(100), unique=True)
    level: Mapped[int] = mapped_column(SmallInteger)
    base_salary_min: Mapped[Optional[Decimal]] = mapped_column(Numeric(12, 2))
    base_salary_max: Mapped[Optional[Decimal]] = mapped_column(Numeric(12, 2))

    employees: Mapped[list["Employee"]] = relationship(back_populates="role")


class Employee(Base):
    __tablename__ = "employees"
    __table_args__ = (CheckConstraint("age >= 18", name="ck_employee_age"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    employee_code: Mapped[str] = mapped_column(String(20), unique=True)
    name: Mapped[str] = mapped_column(String(100))
    email: Mapped[str] = mapped_column(String(150), unique=True)
    age: Mapped[int] = mapped_column(SmallInteger)
    department_id: Mapped[Optional[int]] = mapped_column(ForeignKey("departments.id", ondelete="SET NULL"))
    role_id: Mapped[Optional[int]] = mapped_column(ForeignKey("roles.id", ondelete="SET NULL"))
    manager_id: Mapped[Optional[int]] = mapped_column(ForeignKey("employees.id", ondelete="SET NULL"))
    joining_date: Mapped[date] = mapped_column(Date)
    is_active: Mapped[bool]
    profile: Mapped[Optional[dict]] = mapped_column(JSON)

    department: Mapped[Optional[Department]] = relationship(back_populates="employees")
    role: Mapped[Optional[Role]] = relationship(back_populates="employees")
    manager: Mapped[Optional["Employee"]] = relationship(
        remote_side="Employee.id", back_populates="direct_reports"
    )
    direct_reports: Mapped[list["Employee"]] = relationship(back_populates="manager")
    salaries: Mapped[list["Salary"]] = relationship(back_populates="employee")
    attendance_records: Mapped[list["Attendance"]] = relationship(back_populates="employee")
    project_assignments: Mapped[list["EmployeeProject"]] = relationship(back_populates="employee")


class Salary(Base):
    __tablename__ = "salaries"
    __table_args__ = (
        UniqueConstraint("employee_id", "effective_date", name="uq_salary_employee_date"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    employee_id: Mapped[int] = mapped_column(ForeignKey("employees.id", ondelete="CASCADE"))
    basic_salary: Mapped[Decimal] = mapped_column(Numeric(12, 2))
    bonus: Mapped[Decimal] = mapped_column(Numeric(12, 2))
    effective_date: Mapped[date] = mapped_column(Date)

    employee: Mapped[Employee] = relationship(back_populates="salaries")


class Attendance(Base):
    __tablename__ = "attendance"
    __table_args__ = (
        UniqueConstraint("employee_id", "attendance_date", name="uq_attendance_employee_date"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    employee_id: Mapped[int] = mapped_column(ForeignKey("employees.id", ondelete="CASCADE"))
    attendance_date: Mapped[date] = mapped_column(Date)
    check_in: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True))
    check_out: Mapped[Optional[datetime]] = mapped_column(DateTime(timezone=True))
    status: Mapped[str] = mapped_column(String(20))

    employee: Mapped[Employee] = relationship(back_populates="attendance_records")


class Project(Base):
    __tablename__ = "projects"

    id: Mapped[int] = mapped_column(primary_key=True)
    name: Mapped[str] = mapped_column(String(150), unique=True)
    description: Mapped[Optional[str]]
    start_date: Mapped[date] = mapped_column(Date)
    end_date: Mapped[Optional[date]] = mapped_column(Date)
    budget: Mapped[Decimal] = mapped_column(Numeric(14, 2))
    status: Mapped[str] = mapped_column(String(20))

    employee_assignments: Mapped[list["EmployeeProject"]] = relationship(back_populates="project")


class EmployeeProject(Base):
    __tablename__ = "employee_projects"

    employee_id: Mapped[int] = mapped_column(
        ForeignKey("employees.id", ondelete="CASCADE"), primary_key=True
    )
    project_id: Mapped[int] = mapped_column(
        ForeignKey("projects.id", ondelete="CASCADE"), primary_key=True
    )
    assigned_date: Mapped[date] = mapped_column(Date)
    allocation_percent: Mapped[int] = mapped_column(SmallInteger)
    role_on_project: Mapped[Optional[str]] = mapped_column(String(100))

    employee: Mapped[Employee] = relationship(back_populates="project_assignments")
    project: Mapped[Project] = relationship(back_populates="employee_assignments")
