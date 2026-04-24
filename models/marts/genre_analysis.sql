WITH exploded AS (
    SELECT
        m.movieId,
        TRIM(value) AS genre
    FROM {{ ref('dim_movies') }} m,
    LATERAL FLATTEN(input => m.genre_array)
)
 
SELECT
    e.genre,
    COUNT(DISTINCT e.movieId) AS total_movies,
    AVG(f.rating) AS avg_rating,
    COUNT(f.rating) AS total_ratings
 
FROM exploded e
JOIN {{ ref('fact_ratings') }} f
    ON e.movieId = f.movieId
 
GROUP BY e.genre
ORDER BY avg_rating DESC