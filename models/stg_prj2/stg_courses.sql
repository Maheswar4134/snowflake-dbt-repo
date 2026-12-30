with raw as (
select * from {{source("guru_edtech_prj","courses")}}
),

final as(
    select *,
    case when credits = 4 then 'Advanced' else 'beginner' end as level_of_course,
    case when current_date() between to_date(start_date,'DD/MM/YY') and to_date(end_date,'DD/MM/YY') 
    then 'Active' else 'Inactive' end as course_active_flag,
    current_date() - to_date(start_date,'DD/MM/YY')  -- you can also use this datediff(DAY,to_date(start_date,'DD/MM/YY'),current_date())
    as no_of_days_since_course_started
    from raw
)

select * from final

--datediff(DAY,to_date(start_date,'DD/MM/YY'),current_date())