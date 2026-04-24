SELECT
    tagId,
    tag
FROM {{ source('raw', 'genome_tags') }}