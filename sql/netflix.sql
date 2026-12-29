-- Netflix project - SQL (SQLite)

-- Tables
CREATE TABLE netflix
(show_id VARCHAR(10) PRIMARY KEY,
type VARCHAR(10),
title VARCHAR(200),
country VARCHAR(50),
date_added DATE,
release_year int,
audience VARCHAR(20),
duration int,
year_added int,
month_added VARCHAR(10)
);

CREATE TABLE people
(show_id VARCHAR(10),
name VARCHAR(100),
role VARCHAR(10),
FOREIGN KEY (show_id) REFERENCES netflix(show_id)
);

CREATE TABLE genres
(show_id VARCHAR(10),
genre VARCHAR(50),
FOREIGN KEY (show_id) REFERENCES netflix(show_id)
);

-- Queries

-- 1. Show the first 5 rows of each table
SELECT * FROM netflix LIMIT 5;

-- 2. The different audiences (DISTINCT)
SELECT DISTINCT audience FROM netflix;

-- 3. Titles from Egypt (WHERE)
SELECT title, type, release_year FROM netflix
WHERE country = 'Egypt'
LIMIT 10;

-- 4. Titles that start with 'Love' (LIKE)
SELECT title, type FROM netflix
WHERE title LIKE 'Love%';

-- 5. Movies released between 2000 and 2005 (BETWEEN)
SELECT title, release_year FROM netflix
WHERE type = 'Movie' AND release_year BETWEEN 2000 AND 2005
ORDER BY release_year;

-- 6. The 10 longest movies (ORDER BY)
SELECT title, duration FROM netflix
WHERE type = 'Movie'
ORDER BY duration DESC
LIMIT 10;

-- 7. Number of Movies and TV Shows (COUNT + GROUP BY)
SELECT type, COUNT(*) AS total FROM netflix
GROUP BY type;

-- 8. Titles added each year
SELECT year_added, COUNT(*) AS total FROM netflix
GROUP BY year_added
ORDER BY year_added;

-- 9. Top 10 countries
SELECT country, COUNT(*) AS total FROM netflix
WHERE country != 'Unknown'
GROUP BY country
ORDER BY total DESC
LIMIT 10;

-- 10. Number of titles per audience
SELECT audience, COUNT(*) AS total FROM netflix
GROUP BY audience
ORDER BY total DESC;

-- 11. Average movie duration (AVG)
SELECT ROUND(AVG(duration), 1) AS avg_minutes FROM netflix
WHERE type = 'Movie';

-- 12. Top 10 genres (genres table)
SELECT genre, COUNT(*) AS total FROM genres
GROUP BY genre
ORDER BY total DESC
LIMIT 10;

-- 13. Top 10 directors (people table)
SELECT name, COUNT(*) AS total FROM people
WHERE role = 'Director'
GROUP BY name
ORDER BY total DESC
LIMIT 10;

-- 14. Top 5 genres for TV Shows (JOIN netflix + genres)
SELECT genres.genre, COUNT(*) AS total
FROM genres
JOIN netflix ON genres.show_id = netflix.show_id
WHERE netflix.type = 'TV Show'
GROUP BY genres.genre
ORDER BY total DESC
LIMIT 5;

-- 15. Top 10 actors in Egyptian titles (JOIN netflix + people)
SELECT people.name, COUNT(*) AS total
FROM people
JOIN netflix ON people.show_id = netflix.show_id
WHERE netflix.country = 'Egypt' AND people.role = 'Actor'
GROUP BY people.name
ORDER BY total DESC
LIMIT 10;

-- 16. Dramas added each year (JOIN netflix + genres)
SELECT netflix.year_added, COUNT(*) AS total
FROM genres
JOIN netflix ON genres.show_id = netflix.show_id
WHERE genres.genre = 'Dramas'
GROUP BY netflix.year_added
ORDER BY netflix.year_added;
