SELECT shipper_id AS dim_shippers_id,
       shipper_name
FROM {{ ref('stg_shippers') }}
