SELECT CAST(id AS INT) AS user_id,
       CAST(age AS INT) AS age_group_id,
       CAST(TRIM(gender) AS CHAR(1)) AS gender,
       CAST(occupation_id AS INT) AS occupation_id,
       TRIM(zip_code) AS zip_code
FROM {{ source('bronze', 'users') }}
