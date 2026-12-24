CREATE DATABASE DAY1;

USE DAY1;

CREATE TABLE employees (
    id INT,
    name VARCHAR(50),
    department VARCHAR(20),
    salary INT,
    city VARCHAR(20)
);

INSERT INTO employees VALUES
(1, 'Rahul', 'Sales', 30000, 'Mumbai'),
(2, 'Priya', 'HR', 40000, 'Delhi'),
(3, 'Amit', 'IT', 60000, 'Pune'),
(4, 'Neha', 'Sales', 35000, 'Mumbai'),
(5, 'Rohan', 'IT', 55000, 'Delhi'),
(6, 'Sneha', 'HR', 45000, 'Pune'),
(7, 'Vikas', 'Finance', 50000, 'Bangalore'),
(8, 'Anjali', 'Marketing', 42000, 'Chennai'),
(9, 'Karan', 'IT', 65000, 'Hyderabad'),
(10, 'Pooja', 'Sales', 38000, 'Mumbai'),
(11, 'Arjun', 'HR', 47000, 'Delhi'),
(12, 'Meera', 'Finance', 52000, 'Pune'),
(13, 'Suresh', 'IT', 70000, 'Bangalore'),
(14, 'Kavita', 'Marketing', 43000, 'Chennai'),
(15, 'Manoj', 'Sales', 36000, 'Hyderabad'),
(16, 'Ritika', 'HR', 48000, 'Mumbai'),
(17, 'Deepak', 'Finance', 54000, 'Delhi'),
(18, 'Nisha', 'IT', 62000, 'Pune'),
(19, 'Sanjay', 'Marketing', 41000, 'Bangalore'),
(20, 'Aarti', 'Sales', 39000, 'Chennai'),
(21, 'Vivek', 'IT', 68000, 'Hyderabad'),
(22, 'Shreya', 'HR', 46000, 'Mumbai'),
(23, 'Gaurav', 'Finance', 56000, 'Delhi'),
(24, 'Komal', 'Marketing', 44000, 'Pune'),
(25, 'Akash', 'IT', 72000, 'Bangalore'),
(26, 'Divya', 'Sales', 37000, 'Chennai'),
(27, 'Nitin', 'Finance', 58000, 'Hyderabad'),
(28, 'Isha', 'HR', 49000, 'Mumbai'),
(29, 'Yash', 'IT', 75000, 'Delhi'),
(30, 'Tanvi', 'Marketing', 45000, 'Pune');

SELECT * FROM EMPLOYEES;

UPDATE EMPLOYEES
SET SALARY = 80000
WHERE ID =1;

DELETE FROM EMPLOYEES 
WHERE ID = 1;

DELETE FROM EMPLOYEES 
WHERE DEPARTMENT = 'HR';

SET SQL_SAFE_UPDATES = 0;  #TO OFF SAFE MODE

SELECT * FROM EMPLOYEES;

GRANT SELECT, DELETE ON DAY1.EMPLOYEES TO shreee;

REVOKE DELETE ON DAY1.EMPLOYEES FROM shreee;

SELECT * FROM EMPLOYEES;

DELETE FROM EMPLOYEES
WHERE ID = 4;

ROLLBACK;











