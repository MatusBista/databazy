SELECT
    c.category_name,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_price) AS revenue
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_products') }} p ON p.dim_products_id = f.dim_products_id
JOIN {{ ref('dim_categories') }} c ON c.dim_categories_id = p.dim_categories_id
GROUP BY c.category_name
