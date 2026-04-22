SELECT
    m.movieId,
    m.title,
    AVG(f.rating) AS avg_rating,
    COUNT(f.rating) AS total_ratings
FROM {{ ref('fact_ratings') }} f
JOIN {{ ref('dim_movies') }} m
    ON f.movieId = m.movieId
GROUP BY m.movieId, m.title
HAVING COUNT(f.rating) > 100
ORDER BY avg_rating DESC
LIMIT 50