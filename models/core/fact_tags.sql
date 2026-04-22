{{ config(materialized='table') }}
 
SELECT
    userId,
    movieId,
    tag,
    tag_time
FROM {{ ref('stg_tags') }}