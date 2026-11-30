SELECT s.supplier_id AS dim_suppliers_id,
       s.supplier_name,
       s.contact_name,
       s.postal_code,
       ci.dim_cities_id
FROM {{ ref('stg_suppliers') }} s
JOIN {{ ref('dim_countries') }} co ON co.country_name = s.country
JOIN {{ ref('dim_cities') }} ci ON ci.city_name = s.city AND ci.dim_countries_id = co.dim_countries_id
