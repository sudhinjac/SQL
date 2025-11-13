select title,release_year from sakila.film where title = 'ANONYMOUS HUMAN';

select title,release_year from sakila.film where title != 'ANONYMOUS HUMAN';


# multiple selection

select title,release_year from sakila.film where title in ('ANONYMOUS HUMAN', 'ARMAGEDDON LOST');

select title,release_year from sakila.film where title ='ANONYMOUS HUMAN' or title= 'ARMAGEDDON LOST';

select title,release_year from sakila.film where rental_rate <1.99 and release_year = 2006;

#mathematical operation
select title,release_year from sakila.film where rental_rate <=1.99;

select * from sakila.film where length > 100;

select * from sakila.actor;

# adding column with values but it didnt change the original table.

select *,'actor' as personal_role from sakila.actor;

select * from sakila.actor;

select *, concat(first_name,last_name) as full_name from sakila.actor;

#Mathematical expression

select *, actor_id*100 as calc from sakila.actor;

select *, (actor_id+10)*100 as calc from sakila.actor;

select avg(length) as avg_length from sakila.film;

select rating,avg(length) as avg_length from sakila.film group by rating;

select rating,rental_duration,avg(length) as avg_length from sakila.film group by rating,rental_duration;

select rating, min(length) as avg_length from sakila.film group by 1;

select rating as new_rating from sakila.film having new_rating='G';

select * from sakila.film order by length,rental_duration;

select  rating, avg(length) as avg_length from sakila.film where length < 100 group by rating;

select log(1);



