SELECT CAST(id AS INT) AS genre_movie_id,
       CAST(movie_id AS INT) AS movie_id,
       CAST(genre_id AS INT) AS genre_id
FROM {{ source('bronze', 'genres_movies') }}
