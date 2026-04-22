SELECT
    userId,
    COUNT(*) AS total_ratings,
    AVG(rating) AS avg_rating,
    MIN(rating_time) AS first_activity,
    MAX(rating_time) AS last_activity
FROM {{ ref('stg_ratings') }}
GROUP BY userId
ORDER BY total_ratings DESC
LIMIT 100