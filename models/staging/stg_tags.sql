SELECT
    userId,
    movieId,
    tag,
    TO_TIMESTAMP(timestamp) AS tag_time
FROM ANALYTICS_DB.RAW.tags