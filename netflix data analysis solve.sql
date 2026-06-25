
 --           --------- Netflix Content Strategy Analysis Using SQL -------

select * from netflix_titles;
# 1) Count the number of Movies vs TV Shows

select type,count(*) as total from netflix_titles
group by type;

# 2)Find the most common rating for movies and TV shows
select type ,rating from
(select type,rating,count(*) as rating_count, Row_number() over(partition by type order by count(*) desc)as ranking from netflix_titles 
group by type,rating) t
where ranking=1;

# 3)  List all movies released in a specific year (e.g., 2020)

select title as movie_name ,release_year from netflix_titles
where type="movie" and release_year='2020';

# 4) Find the top 5 countries with the most content on Netflix

select country,count(*) as total_content from netflix_titles
group by country
order by count(*) desc
limit 5 ;

# 5) Identify the longest movie
   
   select title,duration 
   from netflix_titles
   where type="movie"
   order by cast(replace(duration,'min','') as unsigned) desc
   limit 1;
   
# 6) Find content added in the last 5 years
desc netflix_titles;
 select * from netflix_titles
 where str_to_date(date_added, '%M %d, %Y') >= date_sub(curdate(),interval 5 year);
 
 # 7) Find all the movies/TV shows by director 'Rajiv Chilaka'!
 select type,title,director from netflix_titles
 where director='Rajiv chilaka';
 
 # 8)  List all TV shows with more than 5 seasons
 
 SELECT Title,duration
 from netflix_titles
 where type="tv show"
 and cast(substring_index(duration,' ',1)as unsigned )>5;
 
 # 9)  Count the number of content items in each genre
 select listed_in as genre,count(*) as total_content
 from netflix_titles
 group by listed_in
 order by total_content desc;
 
 # 10)Find each year and the average numbers of content release in India on netflix. 
-- return top 5 year with highest avg content release!
select * from netflix_titles;
select release_year,count(*) as total_content
from netflix_titles
where country like '%India%'
group by release_year
order by total_content desc
limit 5;

# 11) List all movies that are documentaries
select type ,title,listed_in 
from netflix_titles
where type="movie"
and listed_in like '%documentaries%';

# 12)  Find all content without a director

select * from netflix_titles
where director is null
or director= '';

# 13) Find how many movies actor 'Salman Khan' appeared in last 10 years!
select count(*) as total_salman_khan_movie 
from netflix_titles
where cast like '%salman khan%' 
and str_to_date(date_added, '%M %d, %Y') >= date_sub(curdate(),interval 10 year);

# 14) Find the top 10 actors who have appeared in the highest number of movies produced in India.
select cast,count(*) as total_movie
from netflix_titles
where type="movie" and country like '%india%'
group by cast
order by total_movie desc
limit 10;

# 15) Categorize the content based on the presence of the keywords 'kill' and 'violence' in 
-- the description field. Label content containing these keywords as 'Bad' and all other 
-- content as 'Good'. Count how many items fall into each category.

select * from netflix_titles;
select
 case
   when description like '%kill%'
   or description like '%violence%'
   then "bad"
   else
    "good"
    end as category,
    count(*) as total_movie
    from netflix_titles
    group by category;
    
    
    #####################################################################################
    
   
   





