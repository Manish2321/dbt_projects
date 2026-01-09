{% macro standardize_date(col) %}
    TO_DATE({{ col }})
{% endmacro %}
