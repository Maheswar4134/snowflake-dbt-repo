-- select *,
-- (sales-sales2)/sales2*100 as change1,
-- (sales2-sales3)/sales3*100 as change2,
-- (sales3-cost)/cost*100 as change3
-- from {{source("guru_source",'PERSON_SALES')}}

select *,
{{ per_change('sales','sales2') }} as change1,
{{ per_change('sales2','sales3') }} as change2,
{{ per_change('sales3','cost') }} as change3
from {{ source("guru_source",'PERSON_SALES') }}