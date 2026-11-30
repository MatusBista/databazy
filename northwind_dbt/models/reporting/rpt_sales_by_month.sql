SELECT
    DATE_TRUNC('month', d.full_date) AS sales_month,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS total_quantity,
    SUM(f.total_price) AS revenue
FROM {{ ref('fact_sales') }} f
JOIN {{ ref('dim_date') }} d ON d.dim_date_id = f.dim_date_id
GROUP BY DATE_TRUNC('month', d.full_date)
