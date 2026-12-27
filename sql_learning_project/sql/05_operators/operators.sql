SELECT name, age, age + 1 AS next_age FROM employees;
SELECT name, age FROM employees WHERE age >= 30;
SELECT name FROM employees WHERE department_id = 1 AND is_active = TRUE;
SELECT name FROM employees WHERE department_id = 1 OR department_id = 2;
SELECT name FROM employees WHERE NOT (department_id = 1);
SELECT name FROM employees WHERE department_id IN (1, 3, 5);
SELECT name FROM employees WHERE department_id NOT IN (1, 3);
SELECT name FROM employees WHERE age BETWEEN 25 AND 30;
SELECT name FROM employees WHERE name LIKE 'A%';
SELECT name FROM employees WHERE name ILIKE '%ra%';
SELECT name FROM employees WHERE department_id IS NULL;
SELECT name FROM employees WHERE department_id IS NOT NULL;
SELECT name FROM departments d
WHERE EXISTS (SELECT 1 FROM employees e WHERE e.department_id = d.id);
