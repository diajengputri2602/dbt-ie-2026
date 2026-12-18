with source as (
    select * from {{ source('raw', 'payments') }}
),

renamed as (
    select
        payment_id,
        order_id,
        customer_id,
        cast(payment_date as timestamp) as payment_date,
        payment_method,
        amount,
        currency,
        status,
        transaction_id,
        card_last_four,
        payment_processor
    from source
)

select * from renamed
