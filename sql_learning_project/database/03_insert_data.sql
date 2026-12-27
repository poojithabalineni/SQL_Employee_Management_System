\c sql_learning_db

INSERT INTO departments (name, location) VALUES
('Engineering', 'Bengaluru'), ('Human Resources', 'Hyderabad'),
('Finance', 'Mumbai'), ('Sales', 'Chennai'),
('Marketing', 'Pune'), ('Legal', 'Delhi');

INSERT INTO roles (title, level, base_salary_min, base_salary_max) VALUES
('Intern', 1, 18000, 25000), ('Software Engineer', 3, 50000, 90000),
('Senior Software Engineer', 5, 90000, 140000),
('Engineering Manager', 7, 140000, 190000),
('HR Specialist', 3, 40000, 70000), ('Financial Analyst', 4, 55000, 85000),
('Sales Executive', 3, 35000, 65000), ('Marketing Specialist', 3, 40000, 75000);

INSERT INTO employees
(employee_code, name, email, age, department_id, role_id, manager_id, joining_date, is_active, profile)
VALUES
('EMP001', 'Aarav Sharma', 'aarav.sharma@example.com', 32, 1, 4, NULL, '2020-01-15', TRUE,
 '{"skills":["Leadership","Architecture"],"city":"Bengaluru"}'),
('EMP002', 'Diya Patel', 'diya.patel@example.com', 28, 1, 3, 1, '2021-03-10', TRUE,
 '{"skills":["Python","PostgreSQL"],"city":"Pune"}'),
('EMP003', 'Kabir Reddy', 'kabir.reddy@example.com', 26, 1, 2, 1, '2022-06-01', TRUE,
 '{"skills":["Java","React"],"city":"Hyderabad"}'),
('EMP004', 'Ananya Iyer', 'ananya.iyer@example.com', 29, 1, 2, 2, '2021-09-20', TRUE,
 '{"skills":["SQL","Data Modeling"],"city":"Chennai"}'),
('EMP005', 'Rohan Mehta', 'rohan.mehta@example.com', 24, 1, 1, 2, '2024-01-08', TRUE,
 '{"skills":["Python"],"city":"Bengaluru"}'),
('EMP006', 'Meera Nair', 'meera.nair@example.com', 31, 2, 5, NULL, '2019-07-12', TRUE,
 '{"skills":["Recruiting","Payroll"],"city":"Hyderabad"}'),
('EMP007', 'Vivaan Das', 'vivaan.das@example.com', 27, 2, 5, 6, '2023-02-14', TRUE,
 '{"skills":["Hiring"],"city":"Kolkata"}'),
('EMP008', 'Ishaan Gupta', 'ishaan.gupta@example.com', 35, 3, 6, NULL, '2018-11-05', TRUE,
 '{"skills":["Budgeting","Forecasting"],"city":"Mumbai"}'),
('EMP009', 'Saanvi Rao', 'saanvi.rao@example.com', 30, 3, 6, 8, '2020-08-17', TRUE,
 '{"skills":["Reporting","Excel"],"city":"Mumbai"}'),
('EMP010', 'Aditya Singh', 'aditya.singh@example.com', 29, 4, 7, NULL, '2021-04-25', TRUE,
 '{"skills":["B2B Sales"],"city":"Chennai"}'),
('EMP011', 'Neha Verma', 'neha.verma@example.com', 26, 4, 7, 10, '2022-10-03', TRUE,
 '{"skills":["Negotiation"],"city":"Delhi"}'),
('EMP012', 'Arjun Kapoor', 'arjun.kapoor@example.com', 34, 5, 8, NULL, '2019-05-19', TRUE,
 '{"skills":["SEO","Content"],"city":"Pune"}'),
('EMP013', 'Pooja Mishra', 'pooja.mishra@example.com', 25, 5, 8, 12, '2023-07-24', TRUE,
 '{"skills":["Analytics"],"city":"Lucknow"}'),
('EMP014', 'Kavya Menon', 'kavya.menon@example.com', 31, NULL, NULL, NULL, '2020-12-01', TRUE, NULL),
('EMP015', 'Rahul Bose', 'rahul.bose@example.com', 33, 1, 3, 1, '2018-02-12', FALSE,
 '{"skills":["Legacy Systems"],"city":"Bengaluru"}');

INSERT INTO salaries (employee_id, basic_salary, bonus, effective_date) VALUES
(1,150000,25000,'2024-01-01'), (1,165000,30000,'2025-01-01'),
(2,115000,15000,'2024-01-01'), (2,125000,18000,'2025-01-01'),
(3,78000,8000,'2024-01-01'), (4,82000,9000,'2024-01-01'),
(5,22000,2000,'2024-01-01'), (6,68000,7000,'2024-01-01'),
(7,48000,5000,'2024-01-01'), (8,95000,12000,'2024-01-01'),
(9,62000,6000,'2024-01-01'), (10,72000,10000,'2024-01-01'),
(11,46000,4000,'2024-01-01'), (12,70000,8000,'2024-01-01'),
(13,52000,5000,'2024-01-01'), (14,88000,11000,'2024-01-01'),
(15,105000,12000,'2024-01-01');

INSERT INTO attendance (employee_id, attendance_date, check_in, check_out, status) VALUES
(1,'2025-01-06','2025-01-06 09:05+05:30','2025-01-06 18:10+05:30','Present'),
(2,'2025-01-06','2025-01-06 09:20+05:30','2025-01-06 17:50+05:30','Present'),
(3,'2025-01-06','2025-01-06 10:05+05:30',NULL,'Absent'),
(4,'2025-01-06','2025-01-06 09:10+05:30','2025-01-06 18:00+05:30','Present'),
(5,'2025-01-06',NULL,NULL,'Leave'),
(6,'2025-01-06','2025-01-06 08:55+05:30','2025-01-06 17:30+05:30','Present'),
(7,'2025-01-06',NULL,NULL,'Absent'),
(8,'2025-01-06','2025-01-06 09:30+05:30','2025-01-06 18:15+05:30','Present'),
(9,'2025-01-06','2025-01-06 09:15+05:30','2025-01-06 18:05+05:30','Present'),
(10,'2025-01-06','2025-01-06 09:00+05:30','2025-01-06 17:45+05:30','Present'),
(11,'2025-01-06',NULL,NULL,'Leave'),
(12,'2025-01-06','2025-01-06 09:25+05:30','2025-01-06 18:20+05:30','Present'),
(13,'2025-01-06','2025-01-06 09:35+05:30','2025-01-06 17:55+05:30','Present');

INSERT INTO projects (name, description, start_date, end_date, budget, status) VALUES
('Customer Portal', 'Redesign customer-facing account management', '2024-08-01', '2025-06-30', 2500000, 'Active'),
('Payroll Modernization', 'Replace the payroll calculation platform', '2024-03-01', '2025-03-31', 1800000, 'Active'),
('Sales Analytics', 'Build a regional sales dashboard', '2025-01-01', NULL, 900000, 'Planned'),
('Employee Mobile App', 'Internal mobile self-service application', '2023-09-01', '2024-12-31', 1200000, 'Completed'),
('Compliance Audit', 'Annual regulatory compliance review', '2025-02-01', '2025-08-31', 600000, 'On Hold');

INSERT INTO employee_projects (employee_id, project_id, assigned_date, allocation_percent, role_on_project) VALUES
(1,1,'2024-08-01',30,'Sponsor'), (2,1,'2024-08-05',70,'Tech Lead'),
(3,1,'2024-08-10',60,'Developer'), (4,2,'2024-03-01',80,'Database Engineer'),
(5,1,'2024-09-01',40,'Intern'), (6,2,'2024-03-10',40,'HR Lead'),
(8,2,'2024-03-15',25,'Finance Reviewer'), (10,3,'2025-01-10',50,'Sales Analyst'),
(12,3,'2025-01-12',40,'Marketing Lead'), (13,3,'2025-01-15',60,'Campaign Analyst'),
(14,4,'2023-09-01',50,'Consultant'), (15,4,'2023-09-01',50,'Maintainer');
