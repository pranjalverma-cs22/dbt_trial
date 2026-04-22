{{ config(materialized='table') }}
 
SELECT
    movieId,
    tagId,
    relevance
FROM {{ ref('stg_genome_scores') }}