use employeeDB;
select * from employee;

#10th OPERATERS 1st Arithmetic Operaters
#....+, -, *, /, % 
select employee_id + 5
from employee;

select employee_age - 2
from employee;

select employee_age * 3
from employee;
select employee_id * 3
from employee;

select employee_id / 2
from employee;

select employee_age % 3
from employee;

#11th COMPARE OPERATAR
#1st (=)
select * from employee
where employee_id  = 5;
select * from employee 
where employee_id =3;
select employee_age from employee
where employee_id = 2;

alter table employee 
add column salary int;

Update employee 
set salary = 30000
where employee_id = 1;
update employee 
set salary = 50000
where employee_id = 2;
update employee 
set salary = 20000
where employee_id = 3;
update employee 
set salary = 10000
where employee_id = 4;
select * from employee;

#2nd (>)
select * from employee 
where salary > 30000;

#3rd (>=)
select * from employee 
where salary >= 10000;

#4th (<)
select * from employee 
where salary < 50000;

#5th (<=)
select * from employee 
where salary <= 30000;

#6th (<)
select * from employee 
where salary < 20000;

#7th (<>)
select * from employee 
where salary <> 30000;

#Logical Operater
#1st AND
select * from employee 
where salary > 30000
AND salary < 50000;
select * from employee 
where salary >20000
AND salary <10000;
select * from employee 
where salary >10000
AND salary <50000;

#2nd OR 
select * from employee 
where salary = 30000
OR salary = 50000;

#3rd NOT
select * from employee 
where NOT salary = 30000;
select * from employee;

use employeedb;
select * from employee;

#Special operater 
#1st BETWEEN
select * from employee
where salary between 50000 and 20000;
select * from employee 
where employee_age between 10000 and 30000;
select * from employee 
where salary between 20000 and 50000;

update employee
set city = 'pune'
where employee_id = 2;
update employee 
set city = 'Mumbai'
where employee_id = 3;
update employee 
set city = 'Delhi'
where employee_id = 4;

#2nd IN 
select * from employee 
where city in ('Nagpur', 'pune', 'mumbai', 'delhi');
select * from employee;

#3rd NOT IN 
select * from employee
where salary not in (50000, 10000);
select * from employee 
where salary not in (30000, 20000);

use employeedb;

#4th LIKE
select * from employee 
where employee_name like 'U%';

select * from employee 
where employee_email like '%l';

select * from employee 
where employee_name like '%A%';

select * from employee 
where employee_name like '_a%';

#5th NOT LIKE
select * from employee 
where employee_name not like 'u%';

#6th IS NULL .....gya column madhe value nhi te column dakvtat
select * from employee 
where employee_surname is null;
select * from employee 
where employee_name is null;

#7th IN NOT NULL ........gya column madhe record ahe te column
select * from employee 
where employee_name is not null;
select * from employee 
where city is not null;

#AGGREGATION FUNCTION 
#1st COUNT()
select count(*) from employee;
select count(city) as count_city from employee;
select count(employee_email) as count_email from employee;

#2nd SUM()
select sum(salary) from employee;
select sum(employee_age) from employee;
select sum(employee_id) from employee;

#3rd AVG
select avg(salary) from employee;
select avg(employee_age) from employee;
select avg(employee_id) from employee;

#4th MAX
select max(salary) from employee;
select max(employee_age) from employee;
select max(employee_id) from employee;

#5th MIN 
select min(salary) from employee;
select min(employee_age) from employee;
select min(employee_id) from employee;

select * from employee;

#6th GROUP BY
select city, sum(salary) from employee 
group by city;
select employee_name, count(employee_age) as count_age from employee 
group by employee_name;
select employee_name, count(*) as count_email from employee 
group by employee_name;

#7th HAVING
select employee_id, count(*) from employee 
group by employee_id
having count(*) >1;
select employee_age, sum(salary) from employee 
group by employee_age
having sum(salary) <50000;

#8th ORDER BY Ascending and Descending
select * from employee 
order by salary asc;
select employee_id from employee 
order by salary desc;

#9th DISTINCT
SELECT distinct city 
from employee;
select distinct employee_email
from employee;

#CASE
select employee_name, salary,
CASE
When salary >=30000 then 'High'
Else 'low'
End as Salary_Status from employee;
select Employee_surname, Employee_age,
CASE
when Employee_age >=43 then 'High'
Else 'low'
End as Age_Status from employee;
select employee_name, salary,
CASE
when salary >=50000 then 'High'
else 'low'
end salary_status from employee;

use employeedb;
select * from employee;

alter table employee add Date_col datetime default Now();

select *, year (date_col) from employee;
select *,month (date_col) from employee;
select *, date (date_col) from employee;

select *, monthname(date_col) from employee;
select *, date_format(date_col,"%d/%m/%y") from employee;
select *, date_format(date_col,"%D/%M/%Y") as Date_form from employee;

select sum(salary) from employee;
select min(employee_age) from employee;
select max(employee_age) from employee;
select count(employee_age) from employee;
select avg(salary) from employee;

select city, sum(salary) from employee 
group by city;
select employee_name, count(employee_age) from employee 
group by employee_name;

#Limit
select * from employee 
limit 3;
select * from employee 
Limit 2;

#Distinct
select distinct city 
from employee;
select distinct employee_name 
from employee;

#Union....Duplicates value remove hotat.
select employee_name from employee 
Union
select employee_name from employee;

#Union All.....Duplicate value thavnya sathi.
select salary from employee 
union all 
select salary from employee;

#Is Null
select * from employee 
where salary is null;

#Is Not Null
select * from employee 
where employee_email is not null;

#Alias/As....short name krnya sathi use hote 
select employee_name As Name
from employee;

use employeedb;
select * from employee;

#STRING FUNCTION 
#1st upper()
select UPPER(employee_Name)
from employee;

#2nd Lower()
select lower(employee_surname)
from employee;

#3rd Length()
select length(employee_name)
as Length_name from employee;

#4th Concat() combine karne
select concat(employee_name,'  ',employee_email)
as concat_name_email from employee;

#5th Concat_ws()
select concat_ws(' - ', employee_name, employee_surname, employee_email, salary)
as concat_format from employee;

alter table employee 
drop column date;

use employeedb;
select * from employee;

alter table employee 
add column Date_of_birth date;

Update employee
set Date_of_birth = '2005-03-15'
where employee_id = 1;
update employee 
set Date_of_birth = '1998-12-25'
where employee_id = 2;
update employee 
set date_of_birth = '2005-10-24'
where employee_id = 3;
update employee 
set date_of_birth = '2005-03-28'
where employee_id = 4;

select * from employee;

#DATE FUNCTIONS
#1st Datediff
select datediff(curdate(), date_of_birth) as date_diff
from employee;
select *, datediff(curdate(), date_of_birth) as date_diff from employee;
select datediff('2025-03-15', '2026-03-15') as date_diff;
select *, datediff(curdate(), date_col) from employee;

#2nd Date_Add
select *, date_add(date_of_birth, interval 1 day) from employee;
select *, date_add(date_col, interval 2 day) as date_add from employee;

#3rd Date_sub
select *, date_sub(date_of_birth, interval 5 month) as month_sub from employee;
select *, date_sub(date_col, interval 2 year) from employee;

#4th Date_Formate
select *, date_format(date_of_birth, "%y-%m-%d") from employee;
select *, date_format(date_col, "%Y/%M/%D") from employee;

select *, date(date_col) from employee;
select *,month(date_col) from employee;
select *, year(date_col) from employee;

#Monthname
select monthname('2025-07-05');
select monthname(date_col) from employee;

#DAYNAME() — हे बाकी
#DAYOFWEEK() — बाकी
# DAYOFYEAR() — बाकी
# WEEK() — बाकी
# QUARTER() — बाकी
# LAST_DAY() — बाकी
# NOW() — बाकी
# CURTIME() — बाकी 

#Dayname
select dayname(2024-08-07);

#Dayofweek
select dayofweek(2023-02-03);

#Windows Function 
select employee_name, salary,
row_number() over (order by salary) as Row_num
from employee;

CREATE TABLE department (
    dept_id INT,
    department VARCHAR(50)
);
select * from employee;

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50)
);
SELECT * FROM department;

SHOW TABLES;
select * from department;

INSERT INTO department (dept_id, department)
VALUES (1, 'IT');
INSERT INTO department (dept_id, department)
VALUES (2, 'HR');
insert into department (dept_id, department)
values (3, 'Finance');
insert into department (dept_id, department)
values (4, 'Sales');

#Joins
#1st Inner join 
#joins bankingdb main hai isme nhi ho raha isliya

use employeedb;
select * from employee;

#SubQuery
#1st Single SubQuery
select *,
(select max(salary) from employee)
from employee;
select *,
(select min(salary) from employee) from employee;
select salary,
(select min(salary) from employee) from employee;

#2nd Multipal query
SELECT * FROM employee
WHERE Employee_id IN (
SELECT Employee_id FROM employee
WHERE City = 'Nagpur'
);

select * from employee 
where employee_name in (
select employee_name from employee 
where employee_age = '21'
);

#coreleted subquery










