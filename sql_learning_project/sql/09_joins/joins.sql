SELECT e.name, d.name AS department_name
FROM employees e
INNER JOIN departments d ON d.id = e.department_id;

SELECT e.name, d.name AS department_name
FROM employees e
LEFT JOIN departments d ON d.id = e.department_id;

SELECT d.name AS department_name, e.name AS employee_name
FROM employees e
RIGHT JOIN departments d ON d.id = e.department_id
ORDER BY d.name;

SELECT d.name AS department_name, e.name AS employee_name
FROM departments d
FULL OUTER JOIN employees e ON e.department_id = d.id;

SELECT d.name AS department_name, r.title AS role_title
FROM departments d
CROSS JOIN roles r;

SELECT employee.name AS employee_name, manager.name AS manager_name
FROM employees employee
LEFT JOIN employees manager ON manager.id = employee.manager_id;

SELECT e.name, d.name AS department_name, p.name AS project_name,
       ep.allocation_percent
FROM employees e
JOIN departments d ON d.id = e.department_id
JOIN employee_projects ep ON ep.employee_id = e.id
JOIN projects p ON p.id = ep.project_id;
