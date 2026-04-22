{{ config(materialized='table') }}
 
SELECT
    movieId,
    title,
    genre_array
FROM {{ ref('stg_movies') }}