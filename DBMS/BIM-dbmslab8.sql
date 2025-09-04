--Task 8: Reporting Aggregated Data using the Group Functions.
--1) Find the highest, lowest, sum, and average salary of all employees. Label the columns
--Maximum, Minimum, Sum and Average respectively. Round your results to the nearest whole
--number.
SELECT 
       ROUND(MAX(salary))   AS Maximum,
       ROUND(MIN(salary))   AS Minimum,
       ROUND(SUM(salary))   AS Sum,
       ROUND(AVG(salary))   AS Average
FROM employees;


--2) Modify the query in task_8_1 to display the minimum, maximum, sum and average salary
--for each job type.
SELECT job_id,
       ROUND(MIN(salary))   AS Minimum,
       ROUND(MAX(salary))   AS Maximum,
       ROUND(SUM(salary))   AS Sum,
       ROUND(AVG(salary))   AS Average
FROM employees
GROUP BY job_id;


--3) Write a query to display the number of people with the same job.
SELECT job_id,
       COUNT(*) AS Number_of_Employees
FROM employees
GROUP BY job_id;


--4) Find the difference between the highest and lowest salaries. Label the column
--DIFFERENCE.
SELECT 
       (MAX(salary) - MIN(salary)) AS DIFFERENCE
FROM employees;


--5) Create a query to display the manager number and the salary of the lowest-paid employee
--for the manager. Exclude anyone whose manager is not known. Exclude any groups where
--the minimum salary is $6,000 or less. Sort the output in descending order of salary.
SELECT manager_id,
       MIN(salary) AS Lowest_Salary
FROM employees
WHERE manager_id IS NOT NULL
GROUP BY manager_id
HAVING MIN(salary) > 6000
ORDER BY Lowest_Salary DESC;
