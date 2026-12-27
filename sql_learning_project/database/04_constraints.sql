\c sql_learning_db

CREATE INDEX IF NOT EXISTS ix_employees_name ON employees(name);
CREATE INDEX IF NOT EXISTS ix_employees_department ON employees(department_id);
CREATE INDEX IF NOT EXISTS ix_attendance_date ON attendance(attendance_date);
CREATE INDEX IF NOT EXISTS ix_salaries_employee_date ON salaries(employee_id, effective_date);
