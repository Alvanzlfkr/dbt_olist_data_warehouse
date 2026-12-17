-- Singular test: harus menghasilkan 0 baris agar PASS.
select
    order_id,
    payment_sequential,
    payment_value,
    payment_type
from {{ ref('stg_order_payments') }}
where payment_value < 0