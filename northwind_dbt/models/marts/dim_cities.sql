SELECT ROW_NUMBER() OVER (ORDER BY c.country, c.city)::INT AS dim_cities_id,
       c.city AS city_name,
       co.dim_countries_id
FROM (
    SELECT city, country FROM {{ ref('stg_customers') }}
    UNION
    SELECT city, country FROM {{ ref('stg_suppliers') }}
) AS c
JOIN {{ ref('dim_countries') }} co ON co.country_name = c.country
