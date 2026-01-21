with payment as (
    select * from {{ ref('stg_stripe__payment') }}
),

orders as (
    select * from {{ ref('stg_jaffle_shop__orders') }}
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        coalesce(payment.amount, 0) as amount
    from payment
    left join orders
    on orders.order_id = payment.order_id
    where payment.payment_status = 'success'
)

select * from final

