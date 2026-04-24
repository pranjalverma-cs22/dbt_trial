{% snapshot movies_snapshot %}
 
{{
    config(
        target_schema='SNAPSHOTS',
        unique_key='movieId',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}
 
SELECT
    movieId,
    title,
    CURRENT_TIMESTAMP AS updated_at
FROM {{ source('raw', 'movies') }}
 
{% endsnapshot %}