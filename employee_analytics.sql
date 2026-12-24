
-- =====================================================
-- PROJECT: EMPLOYEE MANAGEMENT SQL BASICS
-- DATABASE: employee_analytics
-- TOOL: MySQL Workbench
-- =====================================================

-- 1. DATABASE CREATION
CREATE SCHEMA DB_using_sql_query;

CREATE DATABASE DB_using_sql_command;

CREATE DATABASE employee_analytics;

USE employee_analytics;


-- 2. TABLE CREATION
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary INT,
    joining_date DATE,
    city VARCHAR(30)
);


-- 3. INSERTING EMPLOYEE RECORDS
INSERT INTO employees
(emp_id, emp_name, department, salary, joining_date, city)
VALUES
(1, 'Rahul', 'IT', 45000, '2024-01-15', 'Hyderabad'),
(2, 'Priya', 'HR', 35000, '2023-06-10', 'Bangalore'),
(3, 'Arjun', 'IT', 55000, '2022-03-20', 'Hyderabad'),
(4, 'Sneha', 'Finance', 40000, '2024-08-05', 'Chennai'),
(5, 'Kiran', 'HR', 30000, '2025-02-12', 'Hyderabad'),
(6, 'Meera', 'Finance', 50000, '2021-11-18', 'Bangalore'),
(7, 'Ravi', 'IT', 38000, '2023-09-25', 'Pune'),
(8, 'Anjali', 'Marketing', 42000, '2022-12-01', 'Chennai'),
(9, 'Vikram', 'Marketing', 48000, '2024-04-14', 'Hyderabad'),
(10, 'Neha', 'Finance', 36000, '2025-01-08', 'Pune');


-- =====================================================
-- 4. SQL QUESTIONS AND ANSWERS
-- =====================================================


-- Q1. Display all employee records.

SELECT *
FROM employees;


-- Q2. Display employee names and their salaries.

SELECT emp_name, salary
FROM employees;


-- Q3. Find the total number of employees.

SELECT COUNT(*) AS total_employees
FROM employees;


-- Q4. Display employees whose salary is greater than 40000.

SELECT *
FROM employees
WHERE salary > 40000;


-- Q5. Display employees working in the IT department.

SELECT *
FROM employees
WHERE department = 'IT';


-- Q6. Display employees belonging to Hyderabad city.

SELECT *
FROM employees
WHERE city = 'Hyderabad';


-- Q7. Display employees in descending order of salary.

SELECT emp_name, salary
FROM employees
ORDER BY salary DESC;


-- Q8. Find the highest salary among employees.

SELECT MAX(salary) AS highest_salary
FROM employees;


-- Q9. Find the average salary of all employees.

SELECT AVG(salary) AS average_salary
FROM employees;


-- Q10. Display the total salary paid in each department.

SELECT department,
       SUM(salary) AS total_department_salary
FROM employees
GROUP BY department;


-- =====================================================
-- END OF PROJECT
-- =====================================================
