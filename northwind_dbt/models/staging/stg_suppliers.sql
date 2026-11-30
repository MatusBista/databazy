SELECT id AS supplier_id,
       TRIM(name) AS supplier_name,
       TRIM(contact_name) AS contact_name,
       TRIM(address) AS address,
       CASE WHEN TRIM(city) = 'Londona' THEN 'London' ELSE TRIM(city) END AS city,
       NULLIF(TRIM(postal_code), '') AS postal_code,
       TRIM(country) AS country,
       TRIM(phone) AS phone
FROM {{ source('bronze', 'suppliers') }}
