SELECT
    userId,
    movieId,
    tag,
    {{ convert_timestamp('timestamp') }} AS tag_time
FROM {{ source('raw', 'tags') }}