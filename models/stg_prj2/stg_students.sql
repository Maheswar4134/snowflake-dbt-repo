with raw as (
select * from {{ source("guru_edtech_prj","students") }}
),

final as (
    select *,
    YEAR(to_date(ENROLLMENT_DATE, 'DD/MM/YY')) as enrollment_year,
    concat(first_name,' ',last_name) as full_name
    from raw
)
select * from final

