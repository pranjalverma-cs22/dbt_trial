SELECT
    movieId,
    title,
    SPLIT(genres, '|') AS genre_array
FROM ANALYTICS_DB.RAW.movies