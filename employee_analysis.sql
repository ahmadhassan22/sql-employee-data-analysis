-- SQL Employee Data Analysis (MySQL)
-- Author: Ahmad Hassan
-- Description: Create employee table + run analysis queries (Q1-Q10)

-- 1) Create DB + use it
CREATE DATABASE IF NOT EXISTS sql_assignment;
USE sql_assignment;

-- 2) Create table
CREATE TABLE IF NOT EXISTS employee (
  EmpId INT PRIMARY KEY,
  FirstName VARCHAR(30),
  LastName VARCHAR(30),
  Department VARCHAR(30),
  Salary INT,
  HireDate DATE
);

-- 3) Insert sample data
INSERT INTO employee (EmpId, FirstName, LastName, Department, Salary, HireDate) VALUES
(101, 'Alice', 'Johnson', 'IT', 6500, '2020-03-15'),
(102, 'Mark', 'Rivera', 'HR', 4800, '2019-07-22'),
(103, 'Sophia', 'Lee', 'Finance', 7200, '2021-01-10'),
(104, 'Daniel', 'Kim', 'IT', 5800, '2018-11-05'),
(105, 'Emma', 'Brown', 'Marketing', 5300, '2022-04-18'),
(106, 'Liam', 'Patel', 'Finance', 6900, '2020-09-29'),
(107, 'Olivia', 'Garcia', 'HR', 4600, '2017-06-30'),
(108, 'Noah', 'Thompson', 'IT', 7500, '2023-02-12'),
(109, 'Ava', 'Martinez', 'Marketing', 5100, '2019-12-02'),
(110, 'Ethan', 'Davis', 'Finance', 8000, '2016-05-14');

-- Q1: Display every employee and all data
SELECT * FROM employee;

-- Q2: List FirstName, LastName, Salary
SELECT FirstName, LastName, Salary FROM employee;

-- Q3: Employees in IT department
SELECT * FROM employee WHERE Department = 'IT';

-- Q4: Employees with salary greater than 6000
SELECT * FROM employee WHERE Salary > 6000;

-- Q5: Order by HireDate newest to oldest
SELECT * FROM employee ORDER BY HireDate DESC;

-- Q6: Unique departments
SELECT DISTINCT Department FROM employee;

-- Q7: First name starts with 'A'
SELECT * FROM employee WHERE FirstName LIKE 'A%';

-- Q8: Salary between 4000 and 7000
SELECT * FROM employee WHERE Salary BETWEEN 4000 AND 7000;

-- Q9: Average salary
SELECT ROUND(AVG(Salary)) AS AvgSalary FROM employee;

-- Q10: Departments with more than 3 employees
SELECT Department, COUNT(*) AS EmployeeCount
FROM employee
GROUP BY Department
HAVING COUNT(*) > 3;