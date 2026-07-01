with order_item_details as (
    select 
        order_item_id,
        order_id,
        product_id,
        unit_price,
        quantity,
        unit_price*quantity as price_paid 
    from {{ ref('stg_raw__order_items') }} 
),
customer_details as (
    select customer_id, order_id , order_date from {{ ref('stg_raw__orders') }}
)
select 
    o.order_item_id,
    o.order_id,
    o.product_id,
    c.customer_id,
    c.order_date,
    o.unit_price,
    o.quantity,
    o.price_paid
from order_item_details as o left join customer_details as c on o.order_id=c.order_id
--left join since i dont want to loose orders items where there is no data is present 