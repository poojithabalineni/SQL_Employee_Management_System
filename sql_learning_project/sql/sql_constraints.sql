-- ==========================================================
-- BASIC SQL CONSTRAINTS PRACTICE
-- PostgreSQL Beginner Examples
-- ==========================================================

-- Run this file in pgAdmin from top to bottom.
-- Each constraint section contains two CREATE TABLE examples.

CREATE SCHEMA IF NOT EXISTS constraint_practice;
SET search_path TO constraint_practice, public;


-- ==========================================================
-- 1. PRIMARY KEY
-- ==========================================================

/*
Explanation:
A PRIMARY KEY uniquely identifies each row in a table.
It automatically prevents duplicate values and NULL values.

Basic syntax:
student_id INTEGER PRIMARY KEY
*/

DROP TABLE IF EXISTS enrollments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS students CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS student_contacts CASCADE;
DROP TABLE IF EXISTS employee_details CASCADE;
DROP TABLE IF EXISTS student_accounts CASCADE;
DROP TABLE IF EXISTS product_inventory CASCADE;
DROP TABLE IF EXISTS adult_students CASCADE;
DROP TABLE IF EXISTS stock CASCADE;
DROP TABLE IF EXISTS student_status CASCADE;
DROP TABLE IF EXISTS registrations CASCADE;

-- Example 1: Student ID is the primary key.
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(50)
);

INSERT INTO students (student_id, student_name)
VALUES (1, 'Aarav Sharma');

-- Example 2: Product ID is the primary key.
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(50)
);

INSERT INTO products (product_id, product_name)
VALUES (101, 'Laptop');

-- Invalid PRIMARY KEY example:
-- INSERT INTO students (student_id, student_name)
-- VALUES (1, 'Meera Kumar');
-- This fails because student_id 1 already exists.

-- Executable demonstration.
DO $$
BEGIN
    BEGIN
        INSERT INTO students (student_id, student_name)
        VALUES (1, 'Meera Kumar');
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'PRIMARY KEY test: duplicate ID is not allowed';
    END;
END;
$$;

SELECT * FROM students;
SELECT * FROM products;


-- ==========================================================
-- 2. FOREIGN KEY
-- ==========================================================

/*
Explanation:
A FOREIGN KEY connects a column in one table to a PRIMARY KEY in another
table. It prevents inserting child rows that refer to missing parent rows.

Basic syntax:
FOREIGN KEY (department_id)
REFERENCES departments(department_id)
*/

-- Example 1: Departments are the parent table.
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_id, department_name)
VALUES
    (1, 'IT'),
    (2, 'Human Resources');

-- Employee department_id refers to departments.department_id.
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    department_id INTEGER,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

INSERT INTO employees (employee_id, employee_name, department_id)
VALUES (1001, 'Isha Nair', 1);

-- Example 2: Student enrollments refer to the students table.
CREATE TABLE enrollments (
    enrollment_id INTEGER PRIMARY KEY,
    student_id INTEGER,

    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);

INSERT INTO enrollments (enrollment_id, student_id)
VALUES (5001, 1);

-- Invalid FOREIGN KEY example:
-- INSERT INTO employees (employee_id, employee_name, department_id)
-- VALUES (1002, 'Rohan Joshi', 99);
-- This fails because department_id 99 does not exist.

-- Executable demonstration.
DO $$
BEGIN
    BEGIN
        INSERT INTO employees (employee_id, employee_name, department_id)
        VALUES (1002, 'Rohan Joshi', 99);
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'FOREIGN KEY test: missing parent department';
    END;
END;
$$;

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM enrollments;


-- ==========================================================
-- 3. NOT NULL
-- ==========================================================

/*
Explanation:
NOT NULL prevents a column from accepting NULL values.

Basic syntax:
column_name data_type NOT NULL
*/

-- Example 1: Student name and email cannot be NULL.
CREATE TABLE student_contacts (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);

INSERT INTO student_contacts (student_id, student_name, email)
VALUES (1, 'Aarav Sharma', 'aarav@example.com');

-- Example 2: Employee name and salary cannot be NULL.
CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    salary NUMERIC(10,2) NOT NULL
);

INSERT INTO employee_details (employee_id, employee_name, salary)
VALUES (1001, 'Isha Nair', 50000);

-- Invalid NOT NULL example:
-- INSERT INTO student_contacts (student_id, student_name, email)
-- VALUES (2, NULL, 'meera@example.com');
-- This fails because student_name is NOT NULL.

-- Executable demonstration.
DO $$
BEGIN
    BEGIN
        INSERT INTO student_contacts (student_id, student_name, email)
        VALUES (2, NULL, 'meera@example.com');
    EXCEPTION
        WHEN not_null_violation THEN
            RAISE NOTICE 'NOT NULL test: student_name cannot be NULL';
    END;
END;
$$;

SELECT * FROM student_contacts;
SELECT * FROM employee_details;


-- ==========================================================
-- 4. UNIQUE
-- ==========================================================

/*
Explanation:
UNIQUE prevents duplicate values in a column.
Unlike PRIMARY KEY, UNIQUE allows NULL values.

Basic syntax:
column_name data_type UNIQUE
*/

-- Example 1: Student email must be unique.
CREATE TABLE student_accounts (
    account_id INTEGER PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);

INSERT INTO student_accounts (account_id, email)
VALUES (1, 'aarav@example.com');

-- Example 2: Product code must be unique.
CREATE TABLE product_inventory (
    inventory_id INTEGER PRIMARY KEY,
    product_code VARCHAR(20) UNIQUE
);

INSERT INTO product_inventory (inventory_id, product_code)
VALUES (1, 'LAP-001');

-- Invalid UNIQUE example:
-- INSERT INTO student_accounts (account_id, email)
-- VALUES (2, 'aarav@example.com');
-- This fails because the email already exists.

-- Executable demonstration.
DO $$
BEGIN
    BEGIN
        INSERT INTO student_accounts (account_id, email)
        VALUES (2, 'aarav@example.com');
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'UNIQUE test: duplicate email is not allowed';
    END;
END;
$$;

SELECT * FROM student_accounts;
SELECT * FROM product_inventory;


-- ==========================================================
-- 5. CHECK
-- ==========================================================

/*
Explanation:
CHECK ensures that column values meet a condition.

Basic syntax:
age INTEGER CHECK (age >= 18)
*/

-- Example 1: Student age must be at least 18.
CREATE TABLE adult_students (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(50),
    age INTEGER CHECK (age >= 18)
);

INSERT INTO adult_students (student_id, student_name, age)
VALUES (1, 'Kabir Reddy', 20);

-- Example 2: Product quantity cannot be negative.
CREATE TABLE stock (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(50),
    quantity INTEGER CHECK (quantity >= 0)
);

INSERT INTO stock (product_id, product_name, quantity)
VALUES (101, 'Laptop', 10);

-- Invalid CHECK example:
-- INSERT INTO adult_students (student_id, student_name, age)
-- VALUES (2, 'Young Student', 17);
-- This fails because age must be 18 or greater.

-- Executable demonstration.
DO $$
BEGIN
    BEGIN
        INSERT INTO adult_students (student_id, student_name, age)
        VALUES (2, 'Young Student', 17);
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'CHECK test: age must be at least 18';
    END;
END;
$$;

SELECT * FROM adult_students;
SELECT * FROM stock;


-- ==========================================================
-- 6. DEFAULT
-- ==========================================================

/*
Explanation:
DEFAULT automatically supplies a value when no value is inserted.

Basic syntax:
status VARCHAR(20) DEFAULT 'active'
*/

-- Example 1: Student status gets a default value.
CREATE TABLE student_status (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(50),
    status VARCHAR(20) DEFAULT 'active'
        CHECK (status IN ('active', 'inactive'))
);

-- No status is provided, so 'active' is inserted automatically.
INSERT INTO student_status (student_id, student_name)
VALUES (1, 'Isha Nair');

-- Example 2: Registration date gets the current date.
CREATE TABLE registrations (
    registration_id INTEGER PRIMARY KEY,
    student_id INTEGER,
    registration_date DATE DEFAULT CURRENT_DATE
);

INSERT INTO registrations (registration_id, student_id)
VALUES (1, 1);

-- DEFAULT can also be used explicitly.
INSERT INTO student_status
    (student_id, student_name, status)
VALUES
    (2, 'Rohan Joshi', DEFAULT);

-- Invalid example: DEFAULT supplies a value only when it is not written.
-- An explicit value is validated by any other constraint on the column.
-- INSERT INTO student_status (student_id, student_name, status)
-- VALUES (3, 'Test Student', 'unknown');
-- This fails because the CHECK constraint allows only active or inactive.

-- Executable demonstration:
-- DEFAULT itself cannot be violated, but the inserted explicit value is.
DO $$
BEGIN
    BEGIN
        INSERT INTO student_status (student_id, student_name, status)
        VALUES (3, 'Test Student', 'unknown');
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'DEFAULT test: invalid explicit status rejected';
    END;
END;
$$;

SELECT * FROM student_status;
SELECT * FROM registrations;


-- ==========================================================
-- FINAL RESULT CHECK
-- ==========================================================

SELECT 'students' AS table_name, COUNT(*) AS row_count
FROM students
UNION ALL
SELECT 'departments', COUNT(*) FROM departments
UNION ALL
SELECT 'employees', COUNT(*) FROM employees
UNION ALL
SELECT 'products', COUNT(*) FROM products;
