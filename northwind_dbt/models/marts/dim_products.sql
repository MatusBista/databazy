SELECT product_id AS dim_products_id,
       product_name,
       unit,
       category_id AS dim_categories_id,
       supplier_id AS dim_suppliers_id
FROM {{ ref('stg_products') }}
