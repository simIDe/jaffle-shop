select
    id as payment_id,
    orderid as order_id,
    amount/100 as amount,
    status as payment_status,
    created as created_at
from raw.stripe.payment
