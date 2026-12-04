CREATE DATABASE netflix_db;
USE netflix_db;
CREATE TABLE netflix(
show_id INT PRIMARY KEY,
title VARCHAR(100),
genre VARCHAR(50),
release_year INT,
duration INT,
rating DECIMAL(3,1),
country VARCHAR(50),
type VARCHAR(20));

INSERT INTO netflix VALUES
(1,'Stranger Things','scl-f1',2016,50,8,7,'USA','Series'),
(2,'Money Heist','Crime',2017,45,8,2,'spain','series'),
(3,'Dark','Mystery',2017,60,8,8,'Germany','Series'),
(4,'Extraction','Action',2020,117,6,8,'USA','movie'),
(5,'Wednesday','comedy',2022,117,6,8,'USA''Movie'),
(6,'The witcher','fantasy',2019,80,3,0,'poland','series'),
(7,'squid game','Thriller',2021,35,8,0,'south korea','series'),
(8,'Red notice','Action',2021,118,8,3,'USA','Movie'),
(9,'Lucifer','Fantasy',2016,45,8,1,'USA','Series'),
(10,'The oray man','Action',2022,122,0,5,'USA','movie'),
(11,'Breaking Bed','Crime',2008,47,9,5,'USA','series'),
(12,'The Crown','Drama',2010,50,8,6,'UK','Series'),
(13,'You','Thriller',2016,45,NULL,'USA','Series'),
(14,'Bird box','Thriller',2018,124,NULL,NULL,'Movie'),
(15,'The platform','Thriller',2019,94,7,8,NULL,'Movie'),
(16,'Manifest','Drama',2018,45,7,1,'USA','Series'),
(17,'Lost in space','sci-f1',2018,50,NULL,'USA','Series'),
(18,'Lional Holmes','Mystery',2020,123,6,6,6,NULL,'Movie'),
(19,'The Irishman','Crime',2019,209,7,8,'USA','Movie'),
(20,'Elite','Drama',2018,50,7,4,'Spain','Series');

select*from netflix;
Case statements in mysql : Case is used to apply conditional statements in sql
Categories the movies based on rating : select title,rating,case when rating>=9 then"excellent"
when rating>= 8 then "very good"
when rating>= 7 then "Good"
when rating>= 6 then "Average"
else  "Not Rated"
end as rating_category from netflix;

identify the old release,recent release,latest release
<2010--old release
2010 and 2019--recent release
latest release

select title,release year,case when release_year<2010 then"oldest"
when release_year between 2010 and 2019 the "recent" else"latest"
end as release_year from netflix;

count the movies and series separately
select count(case when type="movie"then 1 end)as total_movies,
count(case when type="series"then 1 end)as total series from netflix;

ctes(common table expressions): the concept of cte is used to create a temporary named result set
with recent_movies as(select*from netflix where release_year>2020)select*from recent_movies;
with high_rated as(select*from netflix where rating>8)select*from high_rated;

total no.of movies and series with type_count as(select type,count(*)as total from netflix group by type)
select*from type_count

find the movies with above average rating

handling the null values:
IF null(): You can returns an alternative value if the expression is null.
select*from netflix;
select title,rating,IF null(rating,0)as updated_rating from netflix;

replace from country
select title,ifnull(country,"unknown")as country from netflix;

isnull(): check whether an expression contains null

return 1 if the value is null
returns 0 if the value is not null
select title,rating,is null(rating)as updated_rating from netflix;






