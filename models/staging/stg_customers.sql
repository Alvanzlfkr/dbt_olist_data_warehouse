WITH sources AS (
    SELECT *
    FROM {{ source('raw', 'customers') }}
)

SELECT
    customer_id,
    TRIM(customer_unique_id) AS customer_unique_id,
    CAST(TRIM(customer_zip_code_prefix) AS INTEGER) AS customer_zip_code_prefix,
    LOWER(TRIM(customer_city)) AS customer_city,
    UPPER(TRIM(customer_state)) AS customer_state
FROM sources
