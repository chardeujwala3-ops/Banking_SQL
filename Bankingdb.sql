create database bankingDB;
use bankingdb;
create table customers(
customerid int,
First_name varchar(255),
Last_name varchar(255),
Email varchar(20),
Phone bigint
);


use bankingdb;
select * from customers;

alter table accounts add customerid int unique not null;
insert into accounts values 
(201,"saving",25000,101);
update customers set customerid =null where 101;
#DQL Data Query Language 
select * from movie year 2010;
#PRACTICE SECTION:
use bankingdb;
alter table account add column customerid int;
insert into customers (customerid, first_name, last_name, email, phone, accountcreationdate, date_of_birth) Values 
(102,'ujwala','charde','ujwala@gmail',9356033699,'2026-04-01','2005-03-15'),
(103,'harshika','charde','harshika@gmail',8208104721,'2025-03-23','2006-05-31'),
(104,'purvesh','charde','purvesh@gmail',9876587678,'2026-05-25','2024-10-10'),
(105,'kanishka','charde','kanishka@gmail',987655678,'2023-02-21','2012-10-31'),
(106,'yashsvi','charde','yashsvi@gmail.com',7218806751,'2025-07-15','2015-05-23');
select * from customers;
Alter table customers;
insert into customers (customerid,first_name,email) values
(107,'Harshal','harshal@gmail');

#YE SUB EXAMPLES HAI 
#jab hame column add karne hai to ye formula lagaye
#Alter table customers add column address varchar (20), add column pin code int,....aur add karna hai toaise kare

#Change column name 
#alter table customers change column address location varchar (20);.....isse change hoga

#modify only for data types and name be change krta hai 
#alter table cudtomers modify column pincode varchar(20);

#Alter command

#Rename
#Change column
#Modify change only their datatypes
#Add column

#Drop
#alter table customers drop column pincode,drop column country; 

#Add a column (AccountCreationDate)
#Alter table customers add column accountcreationdate date;

#Constraction: Rule and Regulations 6 type 
#1) primary key
#2) Foregin key
#3) Unique key
#4) Check key
#5) Not Null 
#6) Default

#alter
#alter table customers modify customerid int primary key..asse lavat aste primary key

#unique
#alter table customers modify phone bigint Unique 

#check
#alter table customers modify age int check(age >=18) chack (address != 'nagpur')

#Not Null
#alter table customers modify first_name varchar(20) not null;

#defult 
#alter table customers modify address varchar(25) default 'india';

#delete 
#delete from customers where first_name,'ujwala';
#update
#update customers set phone =case
#when customerid =101 then 678987689
#same here
#same here
#same here
#end
#where customerid in (101,102,103,104);

#1st IS NULL
use bankingdb;
select * from customers
where phone is null;
select * from Customers
where date_of_birth is null;

#2nd IN NOT NULL
select * from customers
where last_name is not null;

use bankingdb;
select * from customers;
alter table customer add column last_name where 107;
insert into accounts values(
(202,"saving",30000,102),
(203,"current",40000,103),
204,"Business",50000,104);

use bankingdb;
select * from customers
where first_name like "U%";

use bankingdb;
select * from customers;

#Upper case 
select *,upper(first_name) from customers;

#Lower case
select *,lower(first_name) as name,lower(last_name) as surname from customers;

#Length
select *,length(first_name) from customers;

#Trim  remove the extra places
select *,trim(first_name) from customers;

#Concat.....combine
select *,concat(first_name," ", last_name," ",email) from customers;

#concat_ws
select *,concat_ws("   =   ",first_name,last_name,email,phone) from customers;

#Left
select *,left(first_name,3) from customers;

#Right
select *,right(first_name,3) from customers;

#Middle ka letter OR / Sub_string
select *,mid(first_name,2,3) from customers;
select *,substr(first_name,2,3) from customers;

#Replace
select *,replace(First_name,"ujwala","ujju") from customers;

select avg(balance) from account;

use college;
select * from students;

alter table students add Date_col datetime default Now();

insert into students (studentid, student_name, age, email, course, phone_no, college_name, country)
(11, 'ujwala', 22, 'chardeujwala@gmail', 'commerce', 8765456789, 'NMV', 'india',);

use bankingdb;
select * from customers;

#Datedifferance Between the two Dates

select *, datediff(curdate(),date_of_birth) from customers;
select *, datediff(accountcreationdate,date_of_birth) from customers;
select *,datediff(current_date, date_of_birth) as date_diff from customers;

#Date add with the interval
select *,date_add(date_of_birth, interval 1 day) from customers;
select *,date_add(date_of_birth, interval -20 year) from customers;

#Datesubstract
select *,date_sub(date_of_birth, interval 10 year) from customers;

select * from customers;
select *,upper(first_name) from customers;
select *,lower(Last_name) from customers;
select *,left(First_name, 3) from customers;
select *,concat(First_name," ",Last_name) as Name_Combine from customers;

select round(50000) as round_value;
select * from customers;

select ceil(89.20) as ceiling_value;

alter table customers add Date_col datetime default Now();

select *,year(date_col) from customers;
select *,Month(date_col) from customers;
select *,date(date_col) from customers;

select *,monthname(date_col) from customers;

select *,month(date_of_birth) as Birthmonth from customers;
select *,datediff(current_Date, date_of_birth) as date_diff from customers;

