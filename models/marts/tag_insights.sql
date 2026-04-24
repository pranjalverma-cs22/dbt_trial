SELECT
    tag,
    COUNT(*) AS tag_count,
    AVG(f.rating) AS avg_rating
FROM {{ ref('fact_tags') }} t
JOIN {{ ref('fact_ratings') }} f
    ON t.movieId = f.movieId
GROUP BY tag
HAVING COUNT(*) > 50
ORDER BY tag_count DESC