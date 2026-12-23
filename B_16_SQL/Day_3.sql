CREATE DATABASE DAY_4;

USE DAY_4;


CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    department_id INT
);

INSERT INTO employees VALUES
(1, 'Rahul', 101),
(2, 'Priya', 102),
(3, 'Amit', 103),
(4, 'Sneha', 104),
(5, 'Karan', 105);


CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(50)
);

INSERT INTO departments VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance'),
(106, 'Marketing'),
(107, 'Sales');

SELECT * FROM EMPLOYEES;









-- INNER JOIN — 5 Questions
-- Display the employee name and department name for all employees who have a matching department.
-- Display the employee ID, employee name, and department name using INNER JOIN.
-- Display only the employees who work in the IT department.
-- Display the employees who work in the HR or Finance department.
-- Display the employee name and department ID for employees whose department exists in the departments table

-- LEFT JOIN — 5 Questions
-- Display all employees along with their department names.
-- Find employees who do not have a matching department.
-- Display employee_name, employee_id, and department_name for all employees.


-- 3. RIGHT JOIN — 5 Questions
-- Display all departments along with the employees working in them.
-- Display departments that do not have any employees.
-- Display employee_name and department_name using RIGHT JOIN.

-- FULL OUTER JOIN
-- Display all employees and all departments, including unmatched records.
-- Display employees without departments and departments without employees.

-- CROSS JOIN
-- Display every possible combination of employee_name and department_name.
-- Display employee_name and department_id from both tables using CROSS JOIN.