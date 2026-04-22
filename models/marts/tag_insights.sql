SELECT
    t.tag,
    COUNT(*) AS tag_count,
    AVG(r.rating) AS avg_rating
FROM {{ ref('stg_tags') }} t
JOIN {{ ref('stg_ratings') }} r
    ON t.movieId = r.movieId
GROUP BY t.tag
HAVING COUNT(*) > 50
ORDER BY tag_count DESC