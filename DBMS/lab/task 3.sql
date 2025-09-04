create database csm2028;

use csm2028;

-- department
create table department(
dept_id numeric(4) primary key,
dept_name varchar(25) not null,
dept_block_no numeric(4)
);
-- rename table depatment to department;
show tables;

-- student
create table student(
stu_id numeric(4) primary key,
stu_name varchar(25) not null,
stu_address varchar(25),
dept_id numeric(4),
age numeric(3),
foreign key (dept_id) references department(dept_id)
);
-- staff
create table staff(
staff_id numeric(4) primary key,
staff_name varchar(25),
dept_id numeric(4),
foreign key(dept_id) references department (dept_id)
);
-- subject
create table subject(
sub_id numeric(4) primary key,
sub_name varchar(25),
sub_code numeric(25),
staff_id numeric(4),
foreign key (staff_id) references staff (staff_id)
);

-- marks

create table marks(
marks_obtain numeric(4),
sub_id numeric(4),
stu_id numeric(4),
primary key (sub_id,stu_id),
foreign key (sub_id) references subject (sub_id),
foreign key (stu_id) references student (stu_id)
);
show tables;

-- Add  
alter table student
add column phone varchar(10);
describe student;

-- modify 
alter table student
modify stu_name varchar(40)not null;
describe student;

-- drop
alter table student
drop column age;
describe student;

-- rename to
alter table student
rename column phone to contact;
describe student;

-- rename 
alter table student
rename student_bim;
describe student_bim;

alter table 

show tables;

-- insert data
describe department;
select * from department;
insert into department values (1,'Computer',100);
insert into department values (2,'DBMS',200);
insert into department values (3,'Economic',300);
insert into department values (4,'Account',400);
insert into department values (5,'OS',500);
insert into department values (6,'NEtworking',600);

select * from student_bim;


insert into student_bim values
(100,'Dharmendra','Biruwa',1,9844346422),
(101,'Arjun','KTM',2,9844653525),
(102,'Ankit', 'Birgunj', 3, 9845684535);
(103,'Aayudh', 'Baitamod', 4, 9845655555);


