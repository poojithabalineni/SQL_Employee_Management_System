SELECT department_id, COUNT(*) AS employees
FROM employees
GROUP BY department_id
ORDER BY employees DESC;

SELECT department_id, AVG(age) AS average_age
FROM employees
GROUP BY department_id
HAVING AVG(age) >= 28;

SELECT status, COUNT(*) AS attendance_rows
FROM attendance
GROUP BY status;

SELECT is_active, department_id, COUNT(*) AS employee_count
FROM employees
GROUP BY is_active, department_id
ORDER BY is_active DESC, department_id;
