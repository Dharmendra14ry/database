--Task 9: Displaying Data from Multiple Tables
--1) Write a query for the HR department to produce the addresses of all the departments. Use
--the LOCATIONS and COUNTRIES tables. Show the location Id, street address, city, state
--or province and country in the output. Using inner join.
SELECT l.location_id,
       l.street_address,
       l.city,
       l.state_province,
       c.country_name
FROM   locations l
INNER JOIN countries c
       ON l.country_id = c.country_id;
       
       select department_id
       from employees
       where first_name='Neena';


--2) The HR department need a report of all employees. Write a query to display the last name,
--department number, and department name for all employees.
SELECT e.last_name,
       e.department_id,
       d.department_name
FROM   employees e
INNER JOIN departments d
       ON e.department_id = d.department_id;


--3) The HR department needs a report of employees in Toronto. Display the last name, job,
--department number, department name and city for all employees who work in Toronto.
SELECT e.last_name,
       e.job_id,
       e.department_id,
       d.department_name,
       l.city
FROM   employees e
INNER JOIN departments d
       ON e.department_id = d.department_id
INNER JOIN locations l
       ON d.location_id = l.location_id
WHERE  l.city = 'Toronto';
