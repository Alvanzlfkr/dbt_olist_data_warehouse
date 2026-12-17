
-- int_customer_payment.sql

WITH orders AS (

    SELECT *
    FROM {{ ref('stg_orders') }}

),

customers AS (

    SELECT *
    FROM {{ ref('stg_customers') }}

),

order_payments AS (

    SELECT *
    FROM {{ ref('stg_order_payments') }}

),

payment_summary AS (

    SELECT
        order_id,
        SUM(payment_value) AS total_payment
    FROM order_payments
    GROUP BY order_id

)

SELECT
    o.order_id,
    o.order_status,
    o.purchase_at,
    c.customer_id,
    c.customer_unique_id,
    ps.total_payment

FROM orders o

JOIN customers c
    ON o.customer_id = c.customer_id

LEFT JOIN payment_summary ps
    ON o.order_id = ps.order_id
