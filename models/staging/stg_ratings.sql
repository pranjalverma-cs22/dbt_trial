SELECT
    userId,
    movieId,
    rating,
    TO_TIMESTAMP(timestamp) AS rating_time
FROM ANALYTICS_DB.RAW.ratings