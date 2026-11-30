SELECT id AS order_detail_id,
       order_id,
       product_id,
       quantity
FROM {{ source('bronze', 'order_details') }}
