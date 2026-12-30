with courses as (
select * from {{ref("stg_courses")}}
),

students as (
select * from {{ref("stg_students")}}
),

enrollments as 
    (
select * from {{ref("stg_enrollments")}}
),

fianl_data as (
    select s.*,e.enrollment_id from students s 
    left join enrollments e 
    on s.student_id = e.student_id
)

select * from fianl_data

