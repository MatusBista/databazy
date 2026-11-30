SELECT employee_id AS dim_employees_id,
       first_name,
       last_name,
       birth_date
FROM {{ ref('stg_employees') }}
