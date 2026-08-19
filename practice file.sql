create database Dmart;
use Dmart;
create table People(
customerid int,
customer_name varchar(50),
customer_phone bigint,
Email varchar(30)
);

#Operaters:
#Special operaters
#Aritematic operaters
#Logical Operaters
#Comparied operaters

#DML insert the table

use Dmart;
Insert into people (Customer_id, First_name, Last_name, Phone, Date_of_birth, Email) values
(01, 'Ujwala', 'Charde', 9356033699, '2005-03-15', 'chardeujwala3@gmail.com'),
(02, 'Harshika', 'charde', 8208104721, '2006-05-31', 'harshikacharde@gmail.com'),
(03, 'Purvesh', 'charde', 8765443456, '2015-10-14', 'purveshcharde@gmail.com'),
(04, 'Kanishka', 'charde', 987656789, '2016-10-31', 'kanishkacharde@gmail.com'),
(05, 'Yashsvi', 'charde', 9876543456, '2017-05-23', 'yashsvicharde@gmail.com');

select * from people;

INSERT INTO people
(customerid, customer_name, customer_phone, Email)
VALUES
(1, 'Ujwala', 987667987667, 'chardeujwala@gmail.com'),
(2, 'Harshika', 87656780987, 'harshika@gmail'),
(3, 'purvesh', 987656789, 'purvesh@gmail'),
(4, 'kumud', 987656789, 'kumud@gmail'),
(5, 'yashsvi', 987545678, 'yashsvi@gmail');

select * from people;

alter table people
add surname varchar(20);

update people
set surname = case customerid
when 1 then 'charde'
when 2 then 'charde'
when 3 then 'charde'
when 4 then 'charde'
when 5 then 'charde'
end;
use dmart;
select * from people;

alter table people
add column age int;
select * from people;

update people
set age = case customerid
when 1 then 22
when 2 then 21
when 3 then 16
when 4 then 12
when 5 then 11
end;
select * from people;

alter table people
modify column age varchar(20);

alter table people 
add column age int;

