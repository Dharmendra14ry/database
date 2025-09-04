
--Task 4: Retrieving Data using SQL SELECT statement
--1) Determine the structure of DEPARTMENTS table and contents.
select table_name from tabs;
describe departments;
select * from departments;

--2) Determine the structure of Employees table.
describe employees;

--3) The HR department wants a query to display the last name, job code, hire date and employee
--number for each employee, with the employee number appearing first. Provide an alias
--STARTDATE for the HIRE_DATE column.
desc employees;
select last_name, job_id, hire_date "Hire date", employee_id 
from employees;

--4) The HR department needs a query to display all unique job codes from the EMPLOYEES
--table.
select distinct (job_id) from employees;

--5) The HR department wants more descriptive column heading for its report on employees.
--Modify the Task_4_3 to Name the column heading, Employee, Job and Hire Date, EMP#
--respectively.
select last_name "Employees", job_id "Job", hire_date "Hire date", employee_id "EMP#"
from employees;

--6) The HR department has requested a report of all employees and their job IDs. Display the
--last name concatenated with the job ID (Separated by a comma and space) and name the
--column Employee and Title.
select last_name||', '|| job_id as "Employee and Title"
from employees;

--Extra queries
select 'The salary of ' ||first_name||' is ' ||salary as"Salary of"
from employees;

select first_name , salary,salary + 10/100 * salary
from employees;

select first_name, salary, NVL(commission_pct,0)
from employees;

select first_name, salary,commission_pct,
salary+salary*nvl(commission_pct,0)as "Total income"
from employees;

select first_name, salary,commission_pct,
salary*(1+nvl(commission_pct,0))as "Monthly income"
from employees;


