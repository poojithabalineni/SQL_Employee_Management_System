SELECT COUNT(*) AS employee_count FROM employees;
SELECT COUNT(department_id) AS employees_with_department FROM employees;
SELECT AVG(age) AS average_age FROM employees;
SELECT MIN(joining_date), MAX(joining_date) FROM employees;
SELECT SUM(basic_salary) AS total_basic_salary FROM salaries;
SELECT STRING_AGG(name, ', ' ORDER BY name) AS employee_names FROM employees;
SELECT COALESCE(MAX(bonus), 0) FROM salaries;
