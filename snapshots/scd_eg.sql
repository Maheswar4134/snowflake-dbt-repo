{% snapshot scd_table %}
{{
    config(
        target_schema = 'random',
        strategy =  'check',
        unique_key = 'ID',
        check_cols = ['FIRST_NAME','LAST_NAME']
    )
}}

select * from {{source("guru_source","SCD_EG")}}
{% endsnapshot %}