SELECT CAST(id AS INT) AS education_id,
       TRIM(name) AS education_name
FROM {{ source('bronze', 'education_levels') }}
