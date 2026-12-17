WITH source AS (
    SELECT *
    FROM {{ source('raw', 'orders') }}
)

SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp as purchase_at,
    order_approved_at as approved_at,
    order_delivered_carrier_date as carrier_delivered_at,
    order_delivered_customer_date as customer_delivered_at,
    order_estimated_delivery_date as estimated_delivery_at
FROM source