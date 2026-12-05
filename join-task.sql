create database joins;
use joins;


CREATE TABLE movies (
    movie_id INT,
    title VARCHAR(255),
    budget DECIMAL(20, 2)
);

CREATE TABLE ratings (
    user_id INT,
    movie_id INT,
    rating DECIMAL(4, 2)
);

CREATE TABLE credits (
    credit_id INT,
    movie_id INT,
    person_name VARCHAR(255),
    role_type VARCHAR(100),
    character_name VARCHAR(255),
    department VARCHAR(100),
    gender VARCHAR(50),
    nationality VARCHAR(100),
    salary DECIMAL(20, 2),
    credit_order INT
);

select movie_id from ratings;
--------------------------------------------------
select m.title , r.rating from movies m
inner join ratings r on m.movie_id = r.movie_id ;
--------------------------------------------------------

select distinct m.title, m.budget from movies m
inner join ratings r on m.movie_id = r.movie_id;
-------------------------------------------------
select distinct m.movie_id, m.title, m.budget from movies m
inner join credits c on m.movie_id = c.movie_id;
--------------------------------------------------------
select m.title, r.rating from movies m
left join ratings r on m.movie_id = r.movie_id;
----------------------------------------------------
select m.movie_id, m.title, m.budget from movies m
left join ratings r on m.movie_id = r.movie_id
where r.movie_id is null;
----------------------------------------------------
select m.title, avg(r.rating) as avg_rating from movies m
left join ratings r on m.movie_id = r.movie_id
group by m.movie_id, m.title;
--------------------------------------------------------
select m.movie_id as movie_movie_id, r.movie_id as rating_movie_id
from movies m
left join ratings r on m.movie_id = r.movie_id
union
select m.movie_id as movie_movie_id, r.movie_id as rating_movie_id
from movies m
right join ratings r on m.movie_id = r.movie_id;
-----------------------------------------------------------------------
select m.movie_id, m.title, 'in movies only' as status
from movies m
left join ratings r on m.movie_id = r.movie_id
where r.movie_id is null
union
select r.movie_id, null as title, 'in ratings only' as status
from movies m
right join ratings r on m.movie_id = r.movie_id
where m.movie_id is null;
------------------------------------------------------------
select movie_id from movies
union
select movie_id from ratings;
----------------------------
select movie_id from movies
union all
select movie_id from ratings;
----------------------------------------------
select cast(title as char(255)) as combined_column
from movies
union all
select cast(user_id as char(255)) as combined_column
from ratings;
-----------------------------------------------------------
select m.movie_id, m.title, count(distinct r.user_id) as unique_users
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by m.movie_id, m.title
having count(distinct r.user_id) > 10;
-------------------------------------------------------------------------
select m.movie_id, m.title, avg(r.rating) as movie_avg_rating
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by m.movie_id, m.title
having avg(r.rating) > (
    select avg(rating)
    from ratings
);
--------------------------------------------------------------------------
select distinct c.movie_id, m.title
from credits c
left join movies m on c.movie_id = m.movie_id
left join ratings r on c.movie_id = r.movie_id
where r.movie_id is null;
----------------------------------------------------------------------



select m.movie_id, m.title, 'in movies only' as status
from movies m
left join ratings r on m.movie_id = r.movie_id
where r.movie_id is null
union
select r.movie_id, null as title, 'in ratings only' as status
from movies m
right join ratings r on m.movie_id = r.movie_id
where m.movie_id is null;
-------------------------------------------------------------------
select movie_id from movies
union
select movie_id from ratings;
----------------------------------
select movie_id from movies
union all
select movie_id from ratings;
------------------------------------------------
select cast(title as char(255)) as combined_column
from movies
union all
select cast(user_id as char(255)) as combined_column
from ratings;
---------------------------------------------------------
select m.movie_id, m.title, count(distinct r.user_id) as unique_users
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by m.movie_id, m.title
having count(distinct r.user_id) > 10;
-----------------------------------------------------------------
select m.movie_id, m.title, avg(r.rating) as movie_avg_rating
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by m.movie_id, m.title
having avg(r.rating) > (
    select avg(rating)
    from ratings
);
----------------------------------------------------------------------
select distinct c.movie_id, m.title from credits c
left join movies m on c.movie_id = m.movie_id
left join ratings r on c.movie_id = r.movie_id
where r.movie_id is null;
----------------------------------------------------------

