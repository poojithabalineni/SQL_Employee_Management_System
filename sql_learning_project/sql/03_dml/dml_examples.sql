INSERT INTO departments (name, location)
VALUES ('Operations', 'Gurugram')
RETURNING id, name;

INSERT INTO departments (name, location) VALUES
('Research', 'Bengaluru'),
('Training', 'Delhi')
RETURNING id, name;

UPDATE employees
SET is_active = FALSE
WHERE id = 15
RETURNING id, name, is_active;

DELETE FROM departments
WHERE name = 'Training'
RETURNING id, name;

INSERT INTO departments (name, location)
VALUES ('Operations', 'Gurugram')
ON CONFLICT (name) DO UPDATE
SET location = EXCLUDED.location
RETURNING id, name, location;
