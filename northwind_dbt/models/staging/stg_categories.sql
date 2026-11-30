SELECT id AS category_id,
       TRIM(name) AS category_name,
       TRIM(description) AS description
FROM {{ source('bronze', 'categories') }}
