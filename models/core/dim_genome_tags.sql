{{ config(materialized='table') }}
 
SELECT
    tagId,
    tag
FROM {{ ref('stg_genome_tags') }}