SELECT
    movieId,
    title,
    SPLIT(genres, '|') AS genre_array
FROM {{ source('raw', 'movies') }}