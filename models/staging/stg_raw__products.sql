with source as (
    select * from {{ source('raw','products') }}
),
renamed as (
    select 
        product_id,
        price,
        stock_quantity,
        coalesce(category,'Unknown') as category,
        coalesce(product_name,'Unknown product') as product_name
    from source
)
select * from renamed