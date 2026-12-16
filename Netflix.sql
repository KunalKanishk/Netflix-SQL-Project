use netflix;

select count(*) from netflix_titles_staging;

select * from netflix_titles_staging;

-- 1. Count the number of Movies vs TV Shows

SELECT
 type, 
 count(*) AS total_no 
 FROM netflix_titles_staging 
GROUP BY type;

-- 2. Find the most common rating for movies and TV shows


WITH RatingCounts AS (
    SELECT
        type,
        rating,
        COUNT(*) AS rating_count
    FROM netflix_titles_staging
    GROUP BY type, rating
),

RankedRatings AS (
    SELECT
        type,
        rating,
        rating_count,
        RANK() OVER (
            PARTITION BY type
            ORDER BY rating_count DESC
        ) AS rating_rank
    FROM RatingCounts
)

SELECT
    type,
    rating AS most_frequent_rating,
    rating_count
FROM RankedRatings
WHERE rating_rank = 1;

-- 3. List all movies released in a specific year (e.g., 2020)

SELECT * 
FROM netflix_titles_staging
WHERE release_year = 2020 AND type = 'Movie';

-- 4. Find the top 5 countries with the most content on Netflix

WITH RECURSIVE CountrySplit AS (
    SELECT
        TRIM(SUBSTRING_INDEX(country, ',', 1)) AS country,
        CASE
            WHEN country LIKE '%,%'
            THEN SUBSTRING(country, LOCATE(',', country) + 1)
            ELSE NULL
        END AS remaining
    FROM netflix_titles_staging
    WHERE country IS NOT NULL
      AND TRIM(country) <> ''

    UNION ALL

    SELECT
        TRIM(SUBSTRING_INDEX(remaining, ',', 1)),
        CASE
            WHEN remaining LIKE '%,%'
            THEN SUBSTRING(remaining, LOCATE(',', remaining) + 1)
            ELSE NULL
        END
    FROM CountrySplit
    WHERE remaining IS NOT NULL
      AND remaining <> ''
)

SELECT
    country,
    COUNT(*) AS total_content
FROM CountrySplit
WHERE country <> ''
GROUP BY country
ORDER BY total_content DESC
LIMIT 5;

-- 5. Identify the longest movie

SELECT
    title,
    duration
FROM netflix_titles_staging
WHERE type = 'Movie'
  AND duration REGEXP '^[0-9]+ min$'
ORDER BY
    CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 1;


-- 6. Categorize content as Bad or Good based on keywords

SELECT
    CASE
        WHEN LOWER(description) LIKE '%kill%'
          OR LOWER(description) LIKE '%violence%'
        THEN 'Bad'
        ELSE 'Good'
    END AS category,
    type,
    COUNT(*) AS content_count
FROM netflix_titles_staging 
GROUP BY category, type
ORDER BY type, category;



-- 7.Find all titles directed by Rajiv Chilaka

WITH RECURSIVE DirectorSplit AS (
    SELECT
        show_id,
        title,
        director,
        TRIM(SUBSTRING_INDEX(director, ',', 1)) AS director_name,
        CASE
            WHEN director LIKE '%,%'
            THEN SUBSTRING(director, LOCATE(',', director) + 1)
            ELSE NULL
        END AS remaining_directors
    FROM netflix_titles_staging 
    WHERE director IS NOT NULL

    UNION ALL

    SELECT
        show_id,
        title,
        director,
        TRIM(SUBSTRING_INDEX(remaining_directors, ',', 1)),
        CASE
            WHEN remaining_directors LIKE '%,%'
            THEN SUBSTRING(
                remaining_directors,
                LOCATE(',', remaining_directors) + 1
            )
            ELSE NULL
        END
    FROM DirectorSplit
    WHERE remaining_directors IS NOT NULL
)

SELECT *
FROM DirectorSplit
WHERE director_name = 'Rajiv Chilaka';



-- 8. List all TV shows with more than 5 seasons

SELECT *
FROM netflix_titles_staging 
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;
  
  
  
  
-- 9. Count content items in each genre

WITH RECURSIVE genres AS (
    SELECT 
        TRIM(SUBSTRING_INDEX(listed_in, ',', 1)) AS genre,
        SUBSTRING(listed_in, LOCATE(',', listed_in) + 1) AS rest
    FROM netflix_titles_staging 
    WHERE listed_in IS NOT NULL

    UNION ALL

    SELECT
        TRIM(SUBSTRING_INDEX(rest, ',', 1)),
        CASE WHEN rest LIKE '%,%'
             THEN SUBSTRING(rest, LOCATE(',', rest) + 1)
             ELSE NULL END
    FROM genres
    WHERE rest IS NOT NULL AND rest <> ''
)
SELECT genre, COUNT(*) AS total_content
FROM genres
WHERE genre <> ''
GROUP BY genre
ORDER BY total_content DESC;

-- 10. Top 5 years with highest percentage of Indian content releases

SELECT
    release_year,
    COUNT(show_id) AS total_release,
    ROUND(
        COUNT(show_id) * 100.0 /
        (SELECT COUNT(show_id)
         FROM netflix
         WHERE country = 'India'), 2
    ) AS avg_release
FROM netflix_titles_staging 
WHERE country = 'India'
GROUP BY release_year
ORDER BY avg_release DESC
LIMIT 5;



















