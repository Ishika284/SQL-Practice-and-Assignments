```sql
-- Use the mydb database
USE mydb;


-- ==========================================
-- PART A: WINDOW FUNCTIONS (15 MARKS)
-- ==========================================

-- Q1. Display employee names, departments, and salaries
-- along with the average salary of all employees using AVG() OVER().

SELECT
    EmployeeName,
    Department,
    Salary,
    AVG(Salary) OVER() AS AverageSalary
FROM employees_dataset;


-- Q2. Display employee names, departments, and salaries
-- along with the total salary of all employees using SUM() OVER().

SELECT
    EmployeeName,
    Department,
    Salary,
    SUM(Salary) OVER() AS TotalSalary
FROM employees_dataset;


-- Q3. Calculate the average salary department-wise
-- using AVG() OVER(PARTITION BY Department).

SELECT
    EmployeeName,
    Department,
    Salary,
    AVG(Salary) OVER(PARTITION BY Department) AS Departmentwise_avgSalary
FROM employees_dataset;


-- Q4. Assign a rank to all employees based on their salary
-- in descending order using RANK() OVER(ORDER BY Salary DESC).

SELECT
    EmployeeName,
    Department,
    Salary,
    RANK() OVER(ORDER BY Salary DESC) AS Salary_rank
FROM employees_dataset;


-- Q5. Assign a separate salary rank to employees within
-- each department using PARTITION BY and ORDER BY.

SELECT
    EmployeeName,
    Department,
    Salary,
    RANK() OVER(
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS Department_rank
FROM employees_dataset;


-- ==========================================
-- PART B: CREATE VIEW (15 MARKS)
-- ==========================================

-- Q6. Employee Details View
-- Create a view displaying EmployeeID, EmployeeName,
-- Department, and City of all employees.

CREATE VIEW EmployeeDetails AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    City
FROM employees_dataset;


-- Q7. High Salary View
-- Create a view displaying employees whose salary
-- is greater than 50000.

CREATE VIEW HighSalaryEmployees AS
SELECT
    *
FROM employees_dataset
WHERE Salary > 50000;


-- Q8. Department View
-- Create a view displaying EmployeeName, Department,
-- and Salary for all employees.

CREATE VIEW DepartmentEmployees AS
SELECT
    EmployeeName,
    Department,
    Salary
FROM employees_dataset;


-- Q9. Senior Employees View
-- Create a view displaying employees whose age
-- is greater than 40.

CREATE VIEW SeniorEmployees AS
SELECT
    *
FROM employees_dataset
WHERE Age > 40;


-- Q10. Top Salary View
-- Create a view displaying EmployeeID, EmployeeName,
-- Department, and Salary for employees earning
-- more than 70000.

CREATE VIEW TopSalaryEmployees AS
SELECT
    EmployeeID,
    EmployeeName,
    Department,
    Salary
FROM employees_dataset
WHERE Salary > 70000;


-- ==========================================
-- RETRIEVE DATA FROM ALL CREATED VIEWS
-- ==========================================

-- Retrieve employee details
SELECT * FROM EmployeeDetails;

-- Retrieve high salary employees
SELECT * FROM HighSalaryEmployees;

-- Retrieve department employees
SELECT * FROM DepartmentEmployees;

-- Retrieve senior employees
SELECT * FROM SeniorEmployees;

-- Retrieve top salary employees
SELECT * FROM TopSalaryEmployees;
```
