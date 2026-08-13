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


