SELECT name, age
FROM employees
WHERE age > (SELECT AVG(age) FROM employees);

SELECT e.name,
       (SELECT MAX(s.basic_salary + s.bonus)
        FROM salaries s
        WHERE s.employee_id = e.id) AS maximum_compensation
FROM employees e;

SELECT name FROM departments
WHERE id IN (SELECT DISTINCT department_id FROM employees WHERE department_id IS NOT NULL);

SELECT p.name
FROM projects p
WHERE EXISTS (
    SELECT 1 FROM employee_projects ep
    WHERE ep.project_id = p.id
);
