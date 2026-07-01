with raw_customers as (
    select
        customer_id,
        signup_date,
        first_name,
        last_name,
        email,
        country
    from
        {{ ref('stg_raw__customers') }}
)
select * from raw_customers