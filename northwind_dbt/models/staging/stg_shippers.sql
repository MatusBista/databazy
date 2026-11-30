SELECT id AS shipper_id,
       TRIM(name) AS shipper_name,
       TRIM(phone) AS phone
FROM {{ source('bronze', 'shippers') }}
