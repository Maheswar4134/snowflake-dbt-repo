{{ config(materialized = 'view') }}

select max(age) as max_age,name,country from users group by name,country