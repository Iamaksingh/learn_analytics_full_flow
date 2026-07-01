with source as (
    select * from {{ source('raw','order_items') }}
),
renamed as (
    select 
        order_item_id,
        order_id,
        product_id,
        unit_price,
        quantity
    from source
)
select * from renamed