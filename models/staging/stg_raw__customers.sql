with source as (
    select * from {{ source('raw', 'customers') }}
),
renamed as (
    select
        customer_id,
        signup_date,
        coalesce(first_name,'Unknown') as first_name,
        coalesce(last_name,'Unknown') as last_name,
        coalesce(email,'unknown@example.com') as email,
        coalesce(country,'Unknown') as country
    from source
)
select * from renamed