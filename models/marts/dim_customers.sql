WITH customers AS(
    SELECT * FROM {{ref('stg_customers') }}
)

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    city,
    state
FROM customers