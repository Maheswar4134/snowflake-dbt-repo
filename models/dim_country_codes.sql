select * from {{ref("country_codes")}} where CountryCode in('IND','RUS')


{% set list_of_countries=dbt_utils.get_column_values(source("guru_source","country_codes"),"CountryCode")%}
{{list_of_countries}}

{%- set list_of_countries = dbt_utils.get_column_values(source("guru_source", "country_codes"),
"CountryCode") -%}
{%- for i in list_of_countries -%}
{{i}}
{% endfor %}