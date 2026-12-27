
-- SQL Assignment: CASE Operator and CTE
-- Database: companydb
-- Total Questions: 10

USE companydb;


-- ==========================================
-- PART A: CASE OPERATOR
-- ==========================================

-- Q-1. Display employee names and salaries.
-- Categorize employees based on salary.

SELECT
    employeename,
    salary,
    CASE
        WHEN salary >= 50000 THEN 'High Salary'
        WHEN salary BETWEEN 30000 AND 50000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS Salary_Category
FROM employees_dataset;


-- Q-2. Display employee names and ages.
-- Classify employees as Young, Adult, or Senior.

SELECT
    employeename,
    TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE()) AS Age,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE()) < 25 THEN 'Young'
        WHEN TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE()) BETWEEN 25 AND 40 THEN 'Adult'
        ELSE 'Senior'
    END AS Age_Category
FROM employees_dataset;


-- Q-3. Assign bonus categories based on salary.

SELECT
    employeename,
    salary,
    CASE
        WHEN salary >= 60000 THEN '20% Bonus'
        WHEN salary BETWEEN 40000 AND 60000 THEN '10% Bonus'
        ELSE '5% Bonus'
    END AS Bonus_Category
FROM employees_dataset;


-- Q-4. Display employee names and departments.
-- Assign department labels using CASE.

SELECT
    employeename,
    department,
    CASE
        WHEN department = 'IT' THEN 'Technology'
        WHEN department = 'HR' THEN 'Human Resources'
        WHEN department = 'Sales' THEN 'Sales Team'
        ELSE 'Other Department'
    END AS New_Department
FROM employees_dataset;


-- Q-5. Display employee performance categories based on salary.

SELECT
    employeename,
    salary,
    CASE
        WHEN salary > 70000 THEN 'Excellent'
        WHEN salary BETWEEN 40000 AND 70000 THEN 'Good'
        ELSE 'Average'
    END AS Performance_Category
FROM employees_dataset;


-- ==========================================
-- PART B: COMMON TABLE EXPRESSIONS (CTE)
-- ==========================================

-- Q-6. Create a CTE named HighSalary
-- to display employees earning more than 50000.

WITH HighSalary AS (
    SELECT *
    FROM employees_dataset
    WHERE salary > 50000
)
SELECT *
FROM HighSalary;


-- Q-7. Create a CTE named ITEmployees
-- to display employees working in the IT department.

WITH ITEmployees AS (
    SELECT *
    FROM employees_dataset
    WHERE department = 'IT'
)
SELECT *
FROM ITEmployees;


-- Q-8. Create a CTE named DepartmentSalary
-- to calculate the total salary of each department.

WITH DepartmentSalary AS (
    SELECT
        department,
        SUM(salary) AS Total_Salary
    FROM employees_dataset
    GROUP BY department
)
SELECT *
FROM DepartmentSalary;


-- Q-9. Create a CTE named YoungEmployees
-- to display employees whose age is below 30.
-- Display names, ages, and departments.

WITH YoungEmployees AS (
    SELECT
        employeename,
        department,
        TIMESTAMPDIFF(YEAR, DateOfBirth, CURDATE()) AS Age
    FROM employees_dataset
)
SELECT *
FROM YoungEmployees
WHERE Age < 30;


-- Q-10. Create a CTE named TopEmployees
-- to find the top 5 highest-paid employees.

WITH TopEmployees AS (
    SELECT *
    FROM employees_dataset
    ORDER BY salary DESC
    LIMIT 5
)
SELECT *
FROM TopEmployees;
