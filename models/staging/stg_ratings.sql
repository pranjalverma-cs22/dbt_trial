SELECT
    userId,
    movieId,
    rating,
    {{ convert_timestamp('timestamp') }} AS rating_time
FROM {{ source('raw', 'ratings') }}