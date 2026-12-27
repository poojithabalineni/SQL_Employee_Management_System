SELECT id, name, age FROM employees WHERE age >= 30;
SELECT id, name FROM employees WHERE department_id = 1;
SELECT id, name FROM employees WHERE department_id IS NULL;
SELECT id, name FROM employees WHERE age BETWEEN 25 AND 30;
SELECT id, name FROM employees WHERE name ILIKE 'A%';
SELECT id, name FROM employees ORDER BY name ASC;
SELECT id, name FROM employees ORDER BY age DESC LIMIT 5 OFFSET 2;
