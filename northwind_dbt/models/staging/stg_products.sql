SELECT id AS product_id,
       TRIM(name) AS product_name,
       supplier_id,
       category_id,
       TRIM(unit) AS unit,
       price
FROM {{ source('bronze', 'products') }}
