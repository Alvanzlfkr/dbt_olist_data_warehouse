
-- int_order_details.sql

WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

order_items AS (

    SELECT *
    FROM {{ ref('stg_order_items') }}

),

products AS (

    SELECT *
    FROM {{ ref('stg_products') }}

),

sellers AS (

    SELECT *
    FROM {{ ref('stg_sellers') }}

)

SELECT
    o.order_id,
    oi.order_item_id,
    o.customer_id,
    o.order_status,
    o.purchase_at,
    oi.product_id,
    p.category_name,
    oi.seller_id,
    s.city,
    s.state,
    oi.price,
    oi.freight_value

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

LEFT JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN sellers s
    ON oi.seller_id = s.seller_id
