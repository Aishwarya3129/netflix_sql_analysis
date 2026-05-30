use netflix_project
select * from [netflix_titless]


-- 1.Content type distribution
SELECT type, COUNT(*) AS total_content
FROM netflix_titless
GROUP BY type;


-- 2.Top countries producing content
SELECT TOP 10 country, COUNT(*) AS
total
FROM netflix_titless
WHERE country is NOT NULL
GROUP BY country
ORDER BY total DESC;


-- 3.Trend over years
SELECT release_year, COUNT(*) AS total
FROM netflix_titless
GROUP BY release_year
ORDER BY release_year;


-- 4.Most popular genres
SELECT TOP 10 listed_in, COUNT(*) AS
total
FROM netflix_titless
GROUP BY listed_in 
ORDER BY total DESC;


-- 5.Content added over time
SELECT YEAR(date_added) AS year,
COUNT(*) AS total
FROM netflix_titless
WHERE date_added IS NOT NULL
GROUP  BY YEAR(date_added)
ORDER BY year;


-- 6.Top directors
SELECT TOP 10 director, COUNT(*) AS
total
FROM netflix_titless
WHERE director is NOT NULL
GROUP BY director
ORDER BY total DESC;


-- 7.Rating distribution
SELECT rating, COUNT(*) AS total
FROM netflix_titless
GROUP BY rating
ORDER BY total DESC;


-- 8.Missing data check
SELECT
SUM(CASE WHEN country IS NULL THEN
1 ELSE 0 END) AS missing_country,
SUM(CASE WHEN director IS NULL
THEN 1 ELSE 0 END) AS missing_director,
SUM(CASE WHEN [cast] IS NULL THEN
1 ELSE 0 END) AS missing_cast
FROM netflix_titless;
