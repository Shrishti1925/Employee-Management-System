
-- Create Employee Management Database

CREATE DATABASE employee_management;

-- Select the database

USE employee_management;

-- Check available databases

SHOW DATABASES;
USE employee_management;
SELECT DATABASE();

SHOW TABLES;

USE employee_management;

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

SHOW TABLES;

DESCRIBE departments;


INSERT INTO departments (department_name, location)
VALUES
('IT', 'Bengaluru'),
('HR', 'Delhi'),
('Finance', 'Mumbai'),
('Marketing', 'Hyderabad'),
('Sales', 'Pune');

SELECT * FROM departments;


CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    gender VARCHAR(10),
    hire_date DATE,
    salary DECIMAL(10,2),
    department_id INT,

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);

DESCRIBE employees;


INSERT INTO employees
(first_name, last_name, email, phone, gender, hire_date, salary, department_id)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', 'Male', '2024-01-15', 45000, 1),
('Priya', 'Verma', 'priya@gmail.com', '9876543211', 'Female', '2023-06-10', 55000, 2),
('Amit', 'Kumar', 'amit@gmail.com', '9876543212', 'Male', '2022-03-20', 65000, 1),
('Sneha', 'Patel', 'sneha@gmail.com', '9876543213', 'Female', '2024-04-05', 40000, 3),
('Shreyansh', 'Singh', 'shreyansh@gmail.com', '9876543214', 'Male', '2021-08-12', 75000, 4),
('Anjali', 'Gupta', 'anjali@gmail.com', '9876543215', 'Female', '2023-11-25', 50000, 2),
('Vikas', 'Yadav', 'vikas@gmail.com', '9876543216', 'Male', '2022-07-18', 60000, 1),
('Neha', 'Reddy', 'neha@gmail.com', '9876543217', 'Female', '2024-02-14', 42000, 5),
('Karan', 'Mehta', 'karan@gmail.com', '9876543218', 'Male', '2020-09-30', 85000, 4),
('Pooja', 'Das', 'pooja@gmail.com', '9876543219', 'Female', '2023-05-16', 48000, 3);

SELECT * FROM employees;

SELECT
    employees.employee_id,
    employees.first_name,
    employees.last_name,
    employees.salary,
    departments.department_name,
    departments.location
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;

SELECT
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


SELECT
    e.employee_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

SELECT
    d.department_name,
    SUM(e.salary) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;
INSERT INTO employees
(first_name, last_name, email, phone, gender,
 hire_date, salary, department_id)
VALUES
('Arjun', 'Malhotra', 'arjun@gmail.com',
 '9876543220', 'Male', '2026-12-16', 50000, 1);
 
 SELECT * FROM employees;
 
 SELECT *
FROM employees
WHERE first_name = 'Arjun';

SELECT *
FROM employees
WHERE department_id = 1;

SELECT *
FROM employees
WHERE employee_id = 11;

UPDATE employees
SET salary = 55000
WHERE employee_id = 11;

SELECT *
FROM employees
WHERE employee_id = 11;

UPDATE employees
SET salary = 55000
WHERE employee_id = 11;

SELECT employee_id, first_name, last_name, salary
FROM employees
WHERE employee_id = 11;

SELECT *
FROM employees
WHERE employee_id = 11;

DELETE FROM employees
WHERE employee_id = 11;

SELECT *
FROM employees
WHERE employee_id = 11;