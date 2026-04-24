{{ config(materialized='table') }}
 
SELECT
    movieId,
    title,
    genre_array,
    ARRAY_SIZE(genre_array) AS genre_count,
 
    CASE
        WHEN ARRAY_SIZE(genre_array) > 2 THEN 'multi_genre'
        ELSE 'single_genre'
    END AS genre_type
 
FROM {{ ref('stg_movies') }}