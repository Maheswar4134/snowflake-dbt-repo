{% macro per_change(col1, col2) %}

    ({{ col2 }} - {{ col1 }}) * 100.0
    / NULLIF({{ col1 }}, 0)

{% endmacro %}