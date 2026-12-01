SELECT ROW_NUMBER() OVER (ORDER BY CAST(rated_at AS TIMESTAMP), CAST(user_id AS INT), isbn)::INT AS rating_id,
       CAST(user_id AS INT) AS user_id,
       CASE
           WHEN LENGTH(SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+')) < 10
               THEN LPAD(SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+'), 10, '0')
           ELSE SUBSTRING(UPPER(TRIM(isbn)) FROM '^[0-9A-Z]+')
       END AS isbn,
       CAST(rating AS INT) AS rating,
       CAST(rated_at AS TIMESTAMP) AS rated_at
FROM {{ source('bronze', 'ratings') }}
