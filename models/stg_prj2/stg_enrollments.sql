with raw as (
select * from {{ source("guru_edtech_prj","enrollments") }}
)

select * from raw