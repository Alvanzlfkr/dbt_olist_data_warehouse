WITH sources AS (
    SELECT *
    FROM {{ source('raw', 'customers') }}
)

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city as city,
    customer_state as state
FROM sources
