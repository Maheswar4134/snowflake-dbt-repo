with customers as (
    select * from {{ref('stg_customers')}}
),

orders as (
    select * from {{ref('stg_orders')}}
),

payments as (
    select * from {{ref('stg_payments')}}
),

customer_level_details as (
    select c.cust_f_name,
           c.cust_l_name,
           c.customer_id,
           min(o.ORDER_DATE) as first_order,
           max(o.ORDER_DATE) as most_recent_order
           from customers c left join orders o 
           on c.customer_id = o.customer_id
           group by c.cust_f_name,
           c.cust_l_name,
           c.customer_id
),

payment_level_details as (
    select o.customer_id,
    sum(p.sales_amount) as total_amount,
    from payments p left join orders o 
    on p.order_id = o.order_id
    group by o.customer_id
),

final_data as (
    select cl.customer_id,
    cl.cust_f_name,
    cl.cust_l_name,
    cl.first_order,
    cl.most_recent_order,
    pl.total_amount 
    from customer_level_details cl left join 
    payment_level_details pl on cl.customer_id = pl.customer_id
)

select * from final_data