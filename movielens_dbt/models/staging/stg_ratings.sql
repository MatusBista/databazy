SELECT CAST(id AS INT) AS rating_id,
       CAST(user_id AS INT) AS user_id,
       CAST(movie_id AS INT) AS movie_id,
       CAST(rating AS INT) AS rating,
       CAST(rated_at AS TIMESTAMP) AS rated_at
FROM {{ source('bronze', 'ratings') }}
