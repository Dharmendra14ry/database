--Task 6: Using Single-Row Functions to Customize Output
--1) The HR department needs a report to display the employee number, last name, salary, and
--salary increased by 15.5% (expressed as a whole number) for each employee. Label the
--column New Salary.
SELECT 
    employee_id AS "Employee Number",
    last_name AS "Last Name",
    salary AS "Current Salary",
    ROUND(salary * (1 + 15.5/100),0) AS "New Salary"
FROM 
    employees;

--2) Modify your task_6_01.sql query to add a column that subtracts the old salary from the new
--salary. Label the column Increase.
SELECT 
    employee_id AS "Employee Number",
    last_name AS "Last Name",
    salary AS "Current Salary",
    ROUND(salary * (1 + 15.5/100)) AS "New Salary",
    ROUND(salary * (1 + 15.5/100)) - salary AS "Increase"
FROM 
    employees;


--3) Write a query that displays the last name and the length of the last name for all employees
--whose name starts with letters J, A or M. Give each column an appropriate label. Sort the
--results by the employees' last names.
SELECT 
first_name as "First_name",
    last_name AS "Last Name",
    LENGTH(last_name) AS "Name Length"
FROM 
    employees
WHERE 
    first_name LIKE 'J%'
    OR first_name LIKE 'A%' 
    OR first_name LIKE 'M%'
ORDER BY 
    last_name;
