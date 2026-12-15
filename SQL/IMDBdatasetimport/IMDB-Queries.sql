USE imdb;

-- 2.Find the first 10 movies ordered by their title alphabetically. 
SELECT * FROM movie;

SELECT title
FROM movie
ORDER BY title ASC
LIMIT 10;

-- 3.List all unique countries from the movie table. 
SELECT * FROM Movie;

SELECT DISTINCT(Country)
FROM movie;

-- 4.Display the title and duration of movies longer than 120 minutes.
SELECT * FROM movie;

SELECT title,duration
FROM movie
WHERE duration > 120; 

-- 5.Count the number of movies produced in the USA.
SELECT * FROM movie; 

SELECT COUNT(title) AS NumOfMovies
FROM Movie
WHERE Country = "USA";

-- 6.Show movies with no production company listed.
 
SELECT title,production_company
FROM Movie
WHERE production_company IS NUll;
 
-- 7.List the title and country of movies that have a worlwide gross income recorded.
SELECT * FROM movie;

SELECT title,country,worlwide_gross_income
FROM movie
WHERE worlwide_gross_income IS NOT NULL;

-- 8.Retrieve movies with “Love” in their title.
SELECT title
FROM movie
WHERE title LIKE "Love%";

-- 9.Display the shortest movie (by duration).
SELECT * FROM movie;

SELECT title,MIN(duration) AS Shortest_Movie
FROM movie
GROUP BY title
ORDER BY Shortest_Movie
LIMIT 1;

-- 10.Find all unique director IDs.
-- name_id ko hi yaha pr director id bola gaya hai
 
SELECT * FROM director_mapping;

SELECT DISTINCT(name_id) AS Director_ID
FROM Director_Mapping;

-- 11.Show all unique actors’ IDs. 
SELECT * FROM names;
SELECT * FROM director_mapping;

SELECT DISTINCT(id) AS Actor_ID
FROM names
ORDER BY id;

SELECT DISTINCT(name_id)
FROM director_mapping
ORDER BY name_id;

-- 12.Count total movies in the dataset.
SELECT * FROM movie;
SELECT COUNT(*) AS NumOfMovie
FROM Movie;

-- 13.List the top 5 movies with the highest average rating.
SELECT * FROM ratings;

SELECT movie_id,avg_rating
FROM ratings
ORDER BY avg_rating DESC
LIMIT 5;

-- 14.Find distinct genres available in the dataset.
SELECT * FROM genre;

SELECT DISTINCT(genre)
FROM genre;

-- 15.List all movies produced in India.  
SELECT * FROM movie;

SELECT title,country
FROM movie
WHERE country = "India";

-- Moderate Level (15 Questions)

-- 1.Find the average movie duration by country.
SELECT * FROM movie;

SELECT AVG(Duration) AS AvgMovieDuration,Country
FROM movie
GROUP BY Country;

-- 2.List the top 5 countries with the most movies.
SELECT * FROM movie;

SELECT COUNT(title) AS NumOfMovies,Country
FROM movie
GROUP BY Country
ORDER BY NumOfMovies DESC
LIMIT 5;

-- 3.Show movies with an average rating greater than 8.0.
SELECT * FROM ratings;
SELECT * FROM movie;

SELECT m.title AS Movies,r.avg_rating
FROM movie AS m
INNER JOIN ratings AS r
ON m.id = r.movie_id
WHERE avg_rating > 8;

-- 4.Show movies along with their genres. 
SELECT * FROM movie;
SELECT * FROM genre;

SELECT m.id,m.title,g.genre
FROM movie AS m
INNER JOIN genre AS g
ON m.id = g.movie_id;

-- 5. Retrieve the director names for each movie. 
SELECT * FROM Director_mapping;
SELECT * FROM movie;
SELECT * FROM names;

-- 6. Find actors who acted in movies with an average rating greater than 7.5.

SELECT * FROM movie;
SELECT * FROM ratings;
SELECT * FROM names;
SELECT * FROM role_mapping;

SELECT m.title,r.avg_rating,n.name
FROM movie m
INNER JOIN ratings r
ON m.id = r.movie_id
INNER JOIN names n 
ON rm.name_id = n.id
WHERE avg_rating > 7.5;
-- names wale table me actors ke naam hai

SELECT * FROM genre;
SELECT * FROM role_mapping;