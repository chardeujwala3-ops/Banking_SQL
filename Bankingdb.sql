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

use bankingdb;
select * from customers;
select * from account;

Insert into account values
(201, "commerce", "25000", 101);
insert into account values
(202, "management", "30000", 102),
(203, "it_sector", "20000", 103),
(204, "all_strem", "10000", 104);

#Joins
#Inner join - return only matching records from both table
select * from customers c
Inner join Account A 
ON C. customerid = A. customerid;

#Outer Join - Sub Types
#1st Left Join
select * from customers C
Left join Account A 
On C. customerid = A. customerid;

#2nd Right Join 
select * from customers C 
Right Join Account A 
on C. customerid = A. customerid;

#3rd Full Join
select * from customers C 
Left Join Account A 
on C. customerid = A. customerid
Union
select * from customers C 
Right Join Account A 
on C. customerid = A. customerid;

#Cross Join 
select * from customers
cross join account;

Use college;
select * from students;
alter table students add column teacherid int;

alter table students
drop column email;
alter table students
drop column course;
alter table students
drop column college_name;
alter table students
drop column country;

insert into students values
(101, "ujwala", 22, 987656789, "2026-08-20", 201),
(102, "saloni", 22, 876545678, "2025-03-12", 202),
(103, "Harshal", 22, 876545687, "2005-10-24", 203);

#Self Join 
select c1. student_name from students c1 
join students c2
on c1. studentid = c2. teacherid;

#Natural Join



use bankingdb;
select * from transactions;

#Insert in transactions

insert into transactions values
(301, "2025-05-10", 20000, "Deposit", 201),
(302, "2025-05-10", 10000, "withdrawl", 202),
(303, "2024-04-08", 3000, "Deposit", 203),
(304, "2025-07-06", 5000, "withdrawl", 204);

alter table transactions 
add column account_id int;

select * from account;
select * from transactions;

#Inner join
select * from account as A
inner join transactions as T
on A. accountid = T. account_id;

select 
a.accountid,
a.account_type,
a.balance,
t.transactionid,
t.transaction_type;

#left join 
select * from account A 
left join transactions T 
on A. accountid = T. account_id;

#right join 
select * from account A 
right join transactions T
on A. accountid = T. account_id;

select * from account A 
inner join transactions T 
on A. accountid = T. account_id
where A. Balance > 10000;

select * from account A 
inner join transactions T 
on A. accountid = T. account_id
where T. transaction_type = "deposit";

select * from account;

#Sub_Query
select avg(Balance) from account;
select *,
(select avg(balance) from account)
from account;

select *,
(select max(balance) from account)
from account;

select *,
(select min(balance) from account)
from account;

#Main query
select *,
(select avg(balance) from account) as avg_sal,
(select max(balance) from account) as max_sal,
(select min(balance) from account) as min_sal
from account;

#sub query
select * from account
where balance > (select avg(balance) from account);

use bankingdb;
select * from transactions;

select avg(amount) from transactions;

select * from transactions
where amount > (select avg(amount) from transactions);

select * from account
where balance > (select avg(balance) from account);

select * from account;
select * from transactions;

select * from transactions 
where transaction_type in (select transaction_type from transactions where transaction_type = 'Deposit');

select * from account
where balance = (select max(balance) from account);

# Windows Function:
#Aggregation  windows function
use bankingdb;
select * from account;

select *,
avg(Balance) over (partition by account_type) from account;
select *,
max(balance) over (partition by account_type) from account; 
select *,
min(Balance) over (partition by account_type) from account;

update account 
set balance = 30000
where accountid = 201;
insert into account values
(205, "management", 80000, 105);

#Ranking Windows Functions
#1st Rank
select *,
rank() over (order by balance desc) from account;

#2nd Row_number
select *,
row_number() over (order by balance desc) from account;

#3rd Dence_rank
select *,
dense_rank() over (order by balance desc) from account;
select *, 
dense_rank() over (partition by account_type order by balance desc) 
from account;

#Values Windows Function
#1st Lag - previous one
select *,
lag (balance) over (partition by account_type order by balance )
from account;

#2nd lead - next one/ record
select *,
lead (balance) over (partition by account_type order by balance )
from account;

#3rd first_value
select *,
first_value (balance) over (partition by account_type order by balance) from account;

#4th last_value
select *,
last_value (balance) over (partition by account_type order by balance) from account;

#5th nth_value
select *,
nth_value (Balance ,2) over (partition by account_type order by balance) from account;

use bankingdb;
select * from account;
#SubQuery 
select *, count(balance) over (partition by account_type order by balance) from account;

update account 
set account_type = 'commerce'
where accountid = 204;

select * from loans;

alter table loans
add column customer_id int;

insert into loans (loan_id, loan_amount, interest_rate, customer_id) values
(301, 1000000, 9.5, 101),
(302, 50000, 8, 102),
(303, 150000, 10, 103),
(304, 870000, 7, 104),
(305, 30000, 5, 105);

select *, rank() over(order by loan_amount desc) from loans;
insert into loans (loan_id, loan_amount, interest_rate, customer_id) values
(306, 10000, 9.5, 106);

select *, dense_rank() Over (order by loan_amount desc) as 'Rank'
from loans;

select *, row_number() over (order by loan_amount desc) as 'Rank'
from loans;

select *, dense_rank() over (partition by customer_id order by loan_amount desc) as den_rank
from loans;

select *, sum(loan_amount) over (order by loan_amount desc) as sum_loan 
from loans; 

select *, lag(loan_amount) over (order by loan_amount desc) from loans;

select *, lead(loan_amount) over (order by loan_amount desc) from loans;

use bankingdb;
select * from loans;
#IF condition 
select *, if(loan_amount >= 50000, "high_balance", "low_balance") as Loan_comp
from loans;

select * from account;

#Case
select *,
case
when balance >=80000 then "Very_High_Balance"
when balance >=30000 then "High_Balance"
when balance >=10000 then "Medium_Balance"
else "Low_balance"
end as B
from account;

select *, if(balance >=30000 and account_type = 'commerce', 'Accepted', 'reject') as Loan_procedure
from account;


#foregin Key

select * from customers;
select * from account;

update account
set customerid =105
where accountid =205;

alter table account
add constraint foreign key (customerid) references customers(customerid);

select * from loans;
select * from customers;

alter table loans
add constraint foreign key (customerid) references customers (customerid);

delete from customers where customerid = 107;

select * from transactions;
select * from account;
alter table transactions add constraint foreign key (accountid) references account (accountid);

alter table transactions
change column account_id  accountid int ;

alter table loans
change column customer_id customerid int;

use bankingdb;
select * from branches;
select * from people;

alter table branches
add column customerid int;

insert into branches (BranchID, branch_name, branch_address, branch_phone, customerid) values
(101, 'Katol_Branch', 'Main_Road_Katol', 9876545678, 01),
(102, 'Nagpur_Branch', 'Main_Road_Nagpur', 8765434567, 02),
(103, 'Mumbai_Branch', 'Main_Road_Mumbai', 8765434567, 03),
(104, 'Dehli_Branch', 'Main_Road_Dehli', 9876788667, 04);

INSERT INTO people (customerid, customer_name, customer_phone, email) VALUES
(01, 'Ujwala', 987656789, 'chardeujwala@gmail.com'),
(02, 'Harshika', 987654345, 'chardeharshika@gmail.com'),
(03, 'Saloni', 876544567, 'chardesaloni@gmail.com'),
(04, 'Sojwal', 764435678, 'chardesojwal@gmail.com');

alter table people
add column branchid int;

update people 
set branchid = 101
where customerid = 1;

update people 
set branchid = 102
where customerid = 2;

update people 
set branchid = 103
where customerid = 3;

update people 
set branchid = 104
where customerid = 4;

select * from branches;
select * from people;
alter table people add constraint fk_branch foreign key (branchid) references branches (branchid);

use bankingdb;
select * from loans;


# VIEWS

# creating a virtual table with the help of view

 create view loan_ujwala as
 select loan_id, loan_amount, end_date, customerid from loans
 where loan_amount >=1000000;

select * from loan_ujwala;

use movies;
select * from film;

# INDEX

select * from film
where genre ='Action';

create index ind_leadstudio on film(leadstudio(255));
show indexes from film;

# Lab Practice
use bankingdb;
select * from account;

create view high_balance_account as
select * from account
where Balance >30000;

select * from high_balance_account;

select * from transactions;
create or replace view high_balance_account as
select A. accountid, A. account_type, A. balance, A. customerid,
T. transactionid,
T. transaction_date,
T. transaction_type,
T. Amount
from account a
inner join transactions t
on a. accountid = t. accountid
where a. balance > 30000;

select * from high_balance_account;


select accountid, account_type, balance, customerid, transactionid, transaction_date, transaction_type, amount
from high_balance_account
order by balance desc;

select * from transactions;
select * from account;




