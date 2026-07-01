with raw_products as (
    select 
        product_id,
        product_name,
        category,
        stock_quantity,
        price as curr_price
    from 
        {{ ref('stg_raw__products') }}
)
select * from raw_products