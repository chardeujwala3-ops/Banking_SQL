create database EmployeeDB;
use EmployeeDB;
create table employee(
employee_id int,
employee_name varchar(20),
employee_surname varchar(25),
employee_Email varchar(25),
employee_Phone bigint,
employee_Age int
);

select * from employee;

Insert into employee (employee_id, employee_name, employee_surname, employee_email, employee_phone, employee_age) values
(1, 'ujwala', 'charde', 'chardeujwala@gmail', 987645678, 21),
(2, 'Geeta', 'Charde', 'harshikacharde@gmail', 9876545678, 43),
(3, 'Harshal', 'Tidke', 'tidkeharshal@gmail', 8765434567, 22),
(4, 'saloni', 'harne', 'saloniharne@gmail', 874567899, 21);

select * from employee;employee

#1st ADD
alter table employee
add column city varchar(20);

#2nd RENAME
alter table employee
rename column city to location;

#3rd MODIFY
alter table employee 
modify column location varchar(25);
alter table employee
modify column employee_name varchar(25);

#4th DROP COLUMN
alter table employee 
drop column location;

#5th PRIMARY KEY
alter table employee 
add primary key (employee_id);

#6th UNIQUE SYNTAX
alter table employee 
add unique (employee_Email);
alter table employee 
add unique (employee_name);

#7th CHECK 
alter table employee 
add check (employee_age >=18);
alter table employee 
add check (employee_age >=18 and employee_age <= 50);

alter table employee 
add column city varchar(20);

alter table employee 
drop column city;

#8th DEFAULT 
alter table employee 
add column city varchar(20) default 'Nagpur';

#9th NOT NULL Column cannot be empty:
alter table employee 
modify column employee_name varchar(25) not null;
alter table employee 
modify column employee_email varchar(25) not null;

#OPERATERS....