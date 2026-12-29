{% set var="Pesala" %}
{%- set var1="Guru" -%}
{{var,var1}}

{# dbt commenting#}

{%- if 1==2 -%}
 {{"I am inside first block"}}
{%- else -%}
 {{"I am inside the second block"}}
{% endif %}