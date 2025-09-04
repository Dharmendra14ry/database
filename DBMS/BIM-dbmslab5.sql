-- 1) salary more than 12000

select last_name, salary
from employees
where salary > 12000;

--2) display lasst_name and departmnet_number for employee number 176

select last_name, department_id
from employees
where employee_id = 176;

--3) display last-name job_ID, and start date fro the employees whose last names 
-- are matos or taylor. order th query in ascending order.

select last_name, job_id, hire_date
from employees
where last_name in ('Matos', 'Taylor')
order by hire_date;


--4) Display the last name and department number of all employees in departments 20 or 50 in
-- ascending alphabetical order by name.

select last_name, department_id from employees
where department_id =20 or department_id=50
order by last_name;


--5) Modify task_5_3 to list the last name and salary of employees who earn between $5,000 and
-- $12,000 and are in department 20 or 50. Label the columns Employee and Monthly salary,
-- respectively.

select last_name as Employee, salary as "Monthly Salary" from employees
where department_id = 20 or department_id = 50
and salary between 5000 and 12000;

-- 6) The HR department needs a report that displays the last name and hire date for all employees
-- who were hired in 1994.

select last_name, hire_date from employees
where hire_date like 1994;


--7) Display the last name and job title of all employees who do not have a manager

select last_name, job_id from employees
where manager_id is null;

-- 8) Display the last name, salary and commission for all employees who earn commissions. sort
-- data in descending order of salary and commissions.

select last_name, salary from employees
where salary is not null;


-- 9) Display all employee last names in which the third letter of the name is a.
select last_name from employees
where last_name Like '__a%';

--10) Display the last names of all employees who have both an a and e in their last names.
select last_name from employees 
where last_name like '%a%' and last_name like '%e%';