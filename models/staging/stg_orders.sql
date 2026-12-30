with raw as(
select * from {{source("guru_project_stg","raw_orders")}}
),

final as (
    select id as order_id,
    ORDER_DATE,
    STATUS,
    USER_ID as customer_id from raw
)

select * from final