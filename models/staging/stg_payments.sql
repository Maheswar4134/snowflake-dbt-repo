with raw as(
select * from {{source("guru_project_stg","raw_payments")}}
),

final as (select ID as payment_id,
order_id,
payment_method as payment_mode,
amount/100 as sales_amount from raw
)

select * from final