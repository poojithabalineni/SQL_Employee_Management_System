"""Runnable psycopg examples for SQL fundamentals and CRUD."""

from __future__ import annotations

from typing import Any, Optional

from python_sql.connection import get_connection


def list_employees(limit: int = 10) -> list[tuple[Any, ...]]:
    with get_connection() as connection:
        with connection.cursor() as cursor:
            cursor.execute(
                "SELECT id, name, email FROM employees ORDER BY id LIMIT %s",
                (limit,),
            )
            return cursor.fetchall()


def find_employee_by_name(search: str) -> list[tuple[Any, ...]]:
    with get_connection() as connection:
        with connection.cursor() as cursor:
            cursor.execute(
                """
                SELECT e.id, e.name, d.name AS department_name
                FROM employees e
                LEFT JOIN departments d ON d.id = e.department_id
                WHERE e.name ILIKE %s
                """,
                (f"%{search}%",),
            )
            return cursor.fetchall()


def department_summary() -> list[tuple[Any, ...]]:
    with get_connection() as connection:
        with connection.cursor() as cursor:
            cursor.execute(
                """
                SELECT d.name, COUNT(e.id), COALESCE(AVG(e.age), 0)
                FROM departments d
                LEFT JOIN employees e ON e.department_id = d.id
                GROUP BY d.id, d.name
                ORDER BY d.name
                """
            )
            return cursor.fetchall()


def update_employee_department(employee_id: int, department_id: Optional[int]) -> bool:
    with get_connection() as connection:
        with connection.cursor() as cursor:
            cursor.execute(
                """
                UPDATE employees
                SET department_id = %s
                WHERE id = %s
                RETURNING id, name
                """,
                (department_id, employee_id),
            )
            return cursor.fetchone() is not None


if __name__ == "__main__":
    print("Employees:")
    for row in list_employees():
        print(row)
    print("\nDepartment summary:")
    for row in department_summary():
        print(row)
