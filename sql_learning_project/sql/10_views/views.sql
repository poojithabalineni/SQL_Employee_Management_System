SELECT * FROM employee_department_view;
SELECT * FROM employee_salary_view ORDER BY effective_date DESC;
SELECT * FROM employee_project_view;
SELECT * FROM department_employee_summary ORDER BY employee_count DESC;
SELECT * FROM employee_attendance_summary;

SELECT department_name, employee_count
FROM department_employee_summary
WHERE employee_count = 0;

REFRESH MATERIALIZED VIEW department_salary_summary;
SELECT * FROM department_salary_summary ORDER BY department_name;
