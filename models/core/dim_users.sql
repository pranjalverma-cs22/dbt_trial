{{ config(materialized='table') }}
 
SELECT DISTINCT
    userId
FROM {{ ref('stg_ratings') }}