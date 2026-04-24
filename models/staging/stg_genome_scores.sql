SELECT
    movieId,
    tagId,
    relevance
FROM {{ source('raw', 'genome_scores') }}