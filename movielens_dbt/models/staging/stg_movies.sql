SELECT CAST(id AS INT) AS movie_id,
       TRIM(title) AS title,
       CAST(release_year AS INT) AS release_year
FROM {{ source('bronze', 'movies') }}
