WITH SOURCE AS (
    SELECT * FROM {{ source('raw', 'sellers')}}
)

select
    seller_id,
    seller_zip_code_prefix,
    seller_city as city,
    seller_state as state
FROM source