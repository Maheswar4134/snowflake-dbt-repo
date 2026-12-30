with raw as (
select * from {{source("guru_project_stg","raw_customers")}}
),

final as(
    select id as customer_id,
    first_name as cust_f_name,
    last_name as cust_l_name from raw
)

select * from final