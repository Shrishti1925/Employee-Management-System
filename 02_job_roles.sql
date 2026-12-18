
-- Employee Management System
-- Module: Job Role Management

USE employee_management;

-- Create job_roles table

CREATE TABLE job_roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(100) NOT NULL,
    min_salary DECIMAL(10,2),
    max_salary DECIMAL(10,2)
);

-- Insert job roles

INSERT INTO job_roles
(role_name, min_salary, max_salary)
VALUES
('Python Developer', 25000, 60000),
('HR Executive', 20000, 45000),
('Accountant', 25000, 50000),
('Software Engineer', 35000, 90000),
('Marketing Executive', 20000, 40000),
('Sales Executive', 18000, 35000);

-- Display job roles

SELECT * FROM job_roles;
