{{ config(materialized='table') }}
 
SELECT
    userId,
    movieId,
    rating,
    rating_time
FROM {{ ref('stg_ratings') }}