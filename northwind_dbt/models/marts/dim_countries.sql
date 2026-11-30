SELECT ROW_NUMBER() OVER (ORDER BY country)::INT AS dim_countries_id,
       country AS country_name
FROM (
    SELECT country FROM {{ ref('stg_customers') }}
    UNION
    SELECT country FROM {{ ref('stg_suppliers') }}
) AS countries
