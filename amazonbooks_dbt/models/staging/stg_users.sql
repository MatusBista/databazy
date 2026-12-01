SELECT CAST(id AS INT) AS user_id,
       TRIM(first_name) AS first_name,
       TRIM(last_name) AS last_name,
       CAST(age AS INT) AS age,
       TRIM(gender) AS gender,
       CAST(occupation_id AS INT) AS occupation_id,
       CAST(education_id AS INT) AS education_id
FROM {{ source('bronze', 'users') }}
