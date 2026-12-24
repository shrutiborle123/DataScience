-- 1. Aggregation Functions(sum, min, max, avg, count)

USE DAY1;

SELECT * FROM EMPLOYEES;

SELECT SUM(SALARY) FROM EMPLOYEES;
SELECT AVG(SALARY) FROM EMPLOYEES;
SELECT MIN(SALARY) FROM EMPLOYEES;
SELECT MAX(SALARY) FROM EMPLOYEES;
SELECT COUNT(SALARY) FROM EMPLOYEES;

-- STRING FUNCTIONS (UPPER, LOWER, LENGTH, CONCATINATE)

SELECT * FROM EMPLOYEES;

SELECT NAME, UPPER(NAME) AS UPPER_NAME FROM EMPLOYEES;
SELECT NAME, LOWER(NAME) AS LOWER_NAME FROM EMPLOYEES;
SELECT NAME, LENGTH(NAME) AS LEN_OF_NAME FROM EMPLOYEES;
SELECT CONCAT(NAME,' : ',SALARY) AS COMBINED FROM EMPLOYEES;

-- LOGICAL FUNCTIONS (AND, OR, BETWEEN , IN, LIKE)

SELECT * FROM EMPLOYEES;

SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'IT' AND SALARY > 35000;

SELECT * FROM EMPLOYEES
WHERE DEPARTMENT = 'IT' OR SALARY > 35000
ORDER BY SALARY DESC;

SELECT * FROM EMPLOYEES
WHERE SALARY BETWEEN 40000 AND 50000
ORDER BY SALARY;

SELECT DISTINCT CITY FROM EMPLOYEES;
SELECT * FROM EMPLOYEES 
WHERE CITY IN('PUNE', 'MUMBAI', 'DELHI');

SELECT * FROM EMPLOYEES
WHERE NAME LIKE 'A%';

SELECT * FROM EMPLOYEES
WHERE NAME LIKE '%A';

SELECT * FROM EMPLOYEES
WHERE NAME LIKE '%A%N%';

-- GROUPBY FUNCTIONS

SELECT * FROM EMPLOYEES;

SELECT DEPARTMENT, COUNT(*) FROM EMPLOYEES
GROUP BY DEPARTMENT;

SELECT DEPARTMENT,CITY, COUNT(*) FROM EMPLOYEES
GROUP BY DEPARTMENT,CITY;

SELECT CITY, COUNT(*) FROM EMPLOYEES
GROUP BY CITY;

SELECT CITY, COUNT(*) FROM EMPLOYEES
GROUP BY CITY
HAVING COUNT(*) > 4;

CREATE DATABASE DATA;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Gender VARCHAR(10),
    Disease VARCHAR(50),
    Doctor VARCHAR(50),
    City VARCHAR(50),
    BillAmount DECIMAL(10,2)
);

INSERT INTO Patients VALUES
(1, 'Amit', 25, 'Male', 'Diabetes', 'Dr. Sharma', 'Pune', 12000),
(2, 'Priya', 32, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3000),
(3, 'Rahul', 45, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 45000),
(4, 'Sneha', 29, 'Female', 'Diabetes', 'Dr. Khan', 'Pune', 15000),
(5, 'Vikas', 50, 'Male', 'Cancer', 'Dr. Patel', 'Mumbai', 80000),
(6, 'Neha', 22, 'Female', 'Fever', 'Dr. Sharma', 'Delhi', 2500),
(7, 'Rohit', 35, 'Male', 'Asthma', 'Dr. Khan', 'Pune', 10000),
(8, 'Anjali', 40, 'Female', 'Cancer', 'Dr. Patel', 'Mumbai', 75000),
(9, 'Karan', 28, 'Male', 'Diabetes', 'Dr. Sharma', 'Delhi', 11000),
(10, 'Pooja', 38, 'Female', 'Heart Disease', 'Dr. Khan', 'Pune', 50000),
(11, 'Arjun', 31, 'Male', 'Fever', 'Dr. Patel', 'Mumbai', 3500),
(12, 'Meera', 27, 'Female', 'Asthma', 'Dr. Sharma', 'Delhi', 9000),
(13, 'Suresh', 55, 'Male', 'Cancer', 'Dr. Khan', 'Pune', 90000),
(14, 'Kavya', 24, 'Female', 'Diabetes', 'Dr. Patel', 'Mumbai', 13000),
(15, 'Manoj', 48, 'Male', 'Heart Disease', 'Dr. Sharma', 'Delhi', 48000),
(16, 'Riya', 30, 'Female', 'Fever', 'Dr. Khan', 'Pune', 2800),
(17, 'Deepak', 42, 'Male', 'Asthma', 'Dr. Patel', 'Mumbai', 9500),
(18, 'Nisha', 36, 'Female', 'Cancer', 'Dr. Sharma', 'Delhi', 85000),
(19, 'Ajay', 33, 'Male', 'Diabetes', 'Dr. Khan', 'Pune', 14000),
(20, 'Simran', 26, 'Female', 'Fever', 'Dr. Patel', 'Mumbai', 3200);


-- Count the number of patients for each disease.
SELECT * FROM Patients;



-- Find the average bill amount for each disease.
-- Find the total bill amount collected by each doctor.
-- Count the number of patients treated by each doctor.
-- Find the maximum bill amount for each disease.
-- Find the minimum bill amount for each disease.
-- Show the average age of patients grouped by gender.
-- Count the number of patients in each city.
-- Find the total bill amount generated from each city.
-- Display diseases having more than 3 patients using GROUP BY and HAVING.
-- Display the top 5 patients with the highest bill amounts.
-- Display the first 3 patient records.
-- Show the top 7 youngest patients.
-- Display 5 patient records after skipping the first 5 records.
-- Display all patients whose age is between 25 and 40.
-- Display all patients whose bill amount is between 10,000 and 50,000.
-- Show all patients whose names start with the letter 'A'.
-- Display patients whose names end with the letter 'a'.
-- Show patients whose city is either Pune or Mumbai using the IN operator.
-- Display patients who are suffering from Diabetes, Cancer, or Asthma using the IN operator.
-- Find all patients whose bill amount is greater than 20,000.
-- Display patients whose age is less than 30 years.
-- Show all patients whose age is greater than 35 and bill amount is greater than 15,000.
-- Find patients who are from Delhi and suffering from Fever.
-- Display patients who are suffering from Cancer or Heart Disease.
-- Show all patients sorted by bill amount in ascending order.
-- Display all patients sorted by age in descending order.









