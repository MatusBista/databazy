{{ config(
    indexes=[
        {'columns': ['dim_date_id']},
        {'columns': ['dim_customers_id']},
        {'columns': ['dim_products_id']},
        {'columns': ['dim_employees_id']},
        {'columns': ['dim_shippers_id']}
    ]
) }}

SELECT od.order_detail_id AS fact_sales_id,
       o.order_id,
       dd.dim_date_id,
       o.customer_id AS dim_customers_id,
       od.product_id AS dim_products_id,
       o.employee_id AS dim_employees_id,
       o.shipper_id AS dim_shippers_id,
       od.quantity,
       p.price AS unit_price,
       od.quantity * p.price AS total_price
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('stg_products') }} p ON p.product_id = od.product_id
JOIN {{ ref('dim_date') }} dd ON dd.full_date = o.order_date
