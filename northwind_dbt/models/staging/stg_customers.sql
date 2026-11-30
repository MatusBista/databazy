SELECT id AS customer_id,
       TRIM(name) AS customer_name,
       TRIM(contact_name) AS contact_name,
       TRIM(address) AS address,
       CASE WHEN TRIM(city) = 'Frankfurt a.M.' THEN 'Frankfurt' ELSE TRIM(city) END AS city,
       NULLIF(TRIM(postal_code), '') AS postal_code,
       TRIM(country) AS country
FROM {{ source('bronze', 'customers') }}
