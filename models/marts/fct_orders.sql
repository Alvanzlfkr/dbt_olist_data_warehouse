{{
    config(
        materialized='incremental',
        unique_key='order_id'
    )
}}

WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

)

SELECT
    order_id,
    customer_id,
    order_status,
    purchase_at,
    approved_at,
    carrier_delivered_at,
    customer_delivered_at,
    estimated_delivery_at

FROM orders

WHERE purchase_at >= '{{ var("start_date") }}'

{% if is_incremental() %}

    AND purchase_at > (
        SELECT MAX(target.purchase_at)
        FROM {{ this }} AS target
    )

{% endif %}