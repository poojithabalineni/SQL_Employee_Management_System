ALTER TABLE employees ADD COLUMN phone VARCHAR(20);
ALTER TABLE employees RENAME COLUMN phone TO mobile_phone;
ALTER TABLE employees ALTER COLUMN mobile_phone TYPE VARCHAR(25);
ALTER TABLE employees DROP COLUMN mobile_phone;

CREATE TABLE ddl_practice (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

INSERT INTO ddl_practice (name) VALUES ('Example');
TRUNCATE TABLE ddl_practice;
DROP TABLE ddl_practice;
