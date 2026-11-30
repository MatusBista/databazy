SELECT id AS employee_id,
       TRIM(first_name) AS first_name,
       TRIM(last_name) AS last_name,
       birth_date,
       TRIM(notes) AS notes
FROM {{ source('bronze', 'employees') }}
