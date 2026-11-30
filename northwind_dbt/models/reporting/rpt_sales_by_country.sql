SELECT
    co.country_name,
    COUNT(DISTINCT f.dim_customers_id) AS customer_count,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.total_price) AS revenue
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_customers') }} cu ON cu.dim_customers_id = f.dim_customers_id
JOIN {{ ref('dim_cities') }} ci ON ci.dim_cities_id = cu.dim_cities_id
JOIN {{ ref('dim_countries') }} co ON co.dim_countries_id = ci.dim_countries_id
GROUP BY co.country_name
