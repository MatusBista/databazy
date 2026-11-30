SELECT category_id AS dim_categories_id,
       category_name,
       description
FROM {{ ref('stg_categories') }}
