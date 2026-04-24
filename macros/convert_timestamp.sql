{% macro convert_timestamp(column_name) %}
    TO_TIMESTAMP({{ column_name }})
{% endmacro %}