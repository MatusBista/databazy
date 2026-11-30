SELECT CAST(id AS INT) AS age_group_id,
       TRIM(name) AS age_group_name
FROM {{ source('bronze', 'age_group') }}
