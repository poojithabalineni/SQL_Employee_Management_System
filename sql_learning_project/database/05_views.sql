\c sql_learning_db

CREATE OR REPLACE VIEW employee_department_view AS
SELECT e.id AS employee_id, e.employee_code, e.name AS employee_name,
       e.email, e.age, e.joining_date, e.is_active,
       d.id AS department_id, d.name AS department_name, d.location
FROM employees e
LEFT JOIN departments d ON d.id = e.department_id;

CREATE OR REPLACE VIEW employee_salary_view AS
SELECT e.id AS employee_id, e.name AS employee_name,
       s.basic_salary, s.bonus,
       s.basic_salary + s.bonus AS total_salary, s.effective_date
FROM employees e
JOIN salaries s ON s.employee_id = e.id;

CREATE OR REPLACE VIEW employee_project_view AS
SELECT e.id AS employee_id, e.name AS employee_name,
       p.id AS project_id, p.name AS project_name, p.status AS project_status,
       ep.assigned_date, ep.allocation_percent, ep.role_on_project
FROM employees e
JOIN employee_projects ep ON ep.employee_id = e.id
JOIN projects p ON p.id = ep.project_id;

CREATE OR REPLACE VIEW department_employee_summary AS
SELECT d.id AS department_id, d.name AS department_name,
       COUNT(e.id) AS employee_count,
       COALESCE(AVG(e.age), 0) AS average_age
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
GROUP BY d.id, d.name;

CREATE OR REPLACE VIEW employee_attendance_summary AS
SELECT e.id AS employee_id, e.name AS employee_name,
       COUNT(a.id) FILTER (WHERE a.status = 'Present') AS present_days,
       COUNT(a.id) FILTER (WHERE a.status = 'Absent') AS absent_days,
       COUNT(a.id) FILTER (WHERE a.status = 'Leave') AS leave_days
FROM employees e
LEFT JOIN attendance a ON a.employee_id = e.id
GROUP BY e.id, e.name;

DROP MATERIALIZED VIEW IF EXISTS department_salary_summary;
CREATE MATERIALIZED VIEW department_salary_summary AS
SELECT d.id AS department_id, d.name AS department_name,
       COUNT(DISTINCT e.id) AS employee_count,
       COALESCE(SUM(s.basic_salary + s.bonus), 0) AS latest_compensation
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
LEFT JOIN salaries s ON s.employee_id = e.id
GROUP BY d.id, d.name;
