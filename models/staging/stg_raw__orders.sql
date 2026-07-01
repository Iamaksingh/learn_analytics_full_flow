with source as (
    select * from {{ source('raw','orders') }}
),
renamed as (
    select 
        order_id,
        customer_id,
        order_date,
        total_amount,
        coalesce(status,'Unknown') as status
    from source
)
select * from renamed