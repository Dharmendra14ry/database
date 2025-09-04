--Task 7: Using Conversion Functions and Conditional Expressions
--1) Using CASE function, write a query that displays the grade of all employees based on the
--value of the column JOB_ID, using the following data:
--Job Grade
--AD_PRES A
--ST_MAN B
--IT_PROG C
--SA_REP D
--ST_CLERK E
--None of the above 0

SELECT employee_id,
       job_id,
       CASE job_id
            WHEN 'AD_PRES'  THEN 'A'
            WHEN 'ST_MAN'   THEN 'B'
            WHEN 'IT_PROG'  THEN 'C'
            WHEN 'SA_REP'   THEN 'D'
            WHEN 'ST_CLERK' THEN 'E'
            ELSE '0'
       END AS grade
FROM employees;
