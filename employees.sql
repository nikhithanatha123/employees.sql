-- Create database
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- Create Employee table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    role VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    experience INT
);

-- Insert sample records
INSERT INTO Employee VALUES
(101, 'Nikhitha', 'QA Tester', 'IT', 42000, 2),
(102, 'Rahul', 'Developer', 'IT', 55000, 3),
(103, 'Aruna', 'HR Executive', 'HR', 38000, 1),
(104, 'Manoj', 'Support Engineer', 'Support', 30000, 1),
(105, 'Sneha', 'Automation Tester', 'IT', 60000, 4);

-- Fetch all employee details
SELECT * FROM Employee;

-- Get employees from IT department
SELECT emp_name, department FROM Employee WHERE department = 'IT';

-- Employees with salary greater than 40,000
SELECT emp_name, salary FROM Employee WHERE salary > 40000;

-- Employees sorted by salary (highest first)
SELECT emp_name, salary FROM Employee ORDER BY salary DESC;

-- Count employees in the company
SELECT COUNT(*) AS total_employees FROM Employee;

-- Average salary in IT department
SELECT AVG(salary) AS average_salary_it 
FROM Employee 
WHERE department = 'IT';

-- Employees with more than 2 years of experience
SELECT emp_name, experience FROM Employee WHERE experience > 2;

-- Highest paid employee
SELECT * FROM Employee 
ORDER BY salary DESC 
LIMIT 1;
