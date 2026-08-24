create database movies;
use movies;
select * from Film;
select * from Film where genre = 'comedy';
select * from film where year = 2010;

#AND & OR (And matlab dono hi True)
#(OR matlab ek true huye to be chalta)

#1st AND
select * from film
Where leadstudio ="sony" and audiencescore >=90;

#2nd OR
select * from film
where leadstudio ="sony" or audiencescore >=90 or genre ="comedy";

#3rd  Not
select * from film
where genre !="action";

#special operaters
#1st IN
select * from film
where genre in ("Action","Comedy","Animation");

#2nd NOT IN
select * from film
where genre not in ("Action","Comedy");
select * from film
where genre not in ("Animation","Thriller");
select * from film
where genre not in ("Metamorphosis","Quest");

#3rd BETWEEN---> range find
select * from film
where audiencescore between 70 and 80;
select * from film
where year between 2007 and 2012;

#4th Like
use movies;
select * from film
#1st %A
where movie like '%A';

#2nd A% 
select * from film
where movie like 'A%';

#3rd 'A%Z'
select * from film 
where movie like 'A%s';

#Order by -clause
select * from film
order by Audiencescore desc;
select * from film
order by movie desc;
select * from film
order by profitability desc;
select movie,audiencescore,genre from film
where genre in ('comedy')
order by audiencescore desc;
select movie,audiencescore,genre from film
where genre in ('Action')
order by movie asc ;
select * from film;
select movie,leadstudio,audiencescore from film
where leadstudio = "disney" and budget >=100
order by audiencescore desc;

#Limit
select * from film
order by audiencescore desc limit 5;

# Offset
select * from film
order by audiencescore desc limit 7 offset 9;
select * from film
order by movie desc limit 3 offset 5;

use movies;
select * from film;

#insert the records
use bankingdb;
insert into accounts values(
(202,"saving",30000,102),
(203,"current",40000,103),
204,"business",50000,104);

use movies;
select * from film;
select distinct genre from film;

select * from film
order by Audiencescore desc limit 3 offset 4;
select * from film
order by story asc limit 2;

use movies;
select * from film;

#Aggregation Funcation
#Before the from 

select count(*) from film;
select sum(budget) from film;
select avg(profitability) from film;
select min(audiencescore) from film;
select max(openprofit) from film;

# find out the max score of all genre..
select genre, max(audiencescore) as score from film
group by genre
order by score desc limit 3;

select movie, max(openprofit) as openprofit from film
group by movie
order by openprofit desc limit 5;

select movie, max(profitability) as profitbility from film
group by movie
order by profitability desc;

#Having
select genre, sum(budget) from film
where leadstudio in ("Disney")
group by genre
having sum(budget)>1000;

select genre, round(avg(audiencescore),1) as score from film
where year between 2010 and 2012
group by genre
having score >70
order by score desc;

select movie,round( max(budget),2) as movie from film
where year between 2009 and 2011
group by movie
having movie < 200
order by movie desc
limit 3  offset 3;

use movies;
select * from film;

select ceil(avg(audiencescore)) from film;
select ceil(avg(RottenTomatoes)) from film;

use movies;
select * from film;

select movie from film
where audiencescore > 80 and genre = "Action";

select * from film 
where audiencescore > 20 or
Genre in (select avg(profitability) from film where genre in ("action", "comedy"));

select movie from film
where audiencescore > 30 or
Genre In (select max(profitability) from film where genre in ("action", "comedy"));


