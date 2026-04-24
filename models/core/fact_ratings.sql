{{ config(
    materialized='incremental',
    unique_key='userId || movieId || rating_time'
) }}
 
WITH source_data AS (
 
    SELECT
        r.userId,
        r.movieId,
        r.rating,
 
        {{ rating_category('r.rating') }} AS rating_category,
 
        r.rating_time,
        DATE_TRUNC('month', r.rating_time) AS rating_month
 
    FROM {{ ref('stg_ratings') }} r
 
    {% if is_incremental() %}
    WHERE r.rating_time > (
        SELECT MAX(t.rating_time)
        FROM {{ this }} t
    )
    {% endif %}
 
)
 
SELECT * FROM source_data