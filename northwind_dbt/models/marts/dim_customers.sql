SELECT cu.customer_id AS dim_customers_id,
       cu.customer_name,
       cu.contact_name,
       cu.postal_code,
       ci.dim_cities_id
FROM {{ ref('stg_customers') }} cu
JOIN {{ ref('dim_countries') }} co ON co.country_name = cu.country
JOIN {{ ref('dim_cities') }} ci ON ci.city_name = cu.city AND ci.dim_countries_id = co.dim_countries_id
