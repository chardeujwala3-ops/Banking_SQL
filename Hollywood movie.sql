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







