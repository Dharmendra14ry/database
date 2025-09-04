--Task 11: Using Set Operators
--1) The HR department needs a list of departments for departments that do not contain the job
--ID ST_CLERK. Use set operators to create this report.
SELECT DISTINCT department_id
FROM   employees
WHERE  department_id IS NOT NULL

MINUS

SELECT DISTINCT department_id
FROM   employees
WHERE  job_id = 'ST_CLERK';

--2) Create a report that lists the employee ID and job ID of those employees who currently have
--a job title that is the same as their job title when they were initially hired by the company
--(they changed jobs but have now gone back to doing their original job).
SELECT department_id, department_name
FROM   departments
WHERE  department_id IN (
         SELECT DISTINCT department_id
         FROM   employees
         WHERE  department_id IS NOT NULL
         MINUS
         SELECT DISTINCT department_id
         FROM   employees
         WHERE  job_id = 'ST_CLERK'
       );
