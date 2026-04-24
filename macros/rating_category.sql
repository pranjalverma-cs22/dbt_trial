{% macro rating_category(column_name) %}
    CASE
        WHEN {{ column_name }} >= 4 THEN 'high'
        WHEN {{ column_name }} >= 2 THEN 'medium'
        ELSE 'low'
    END
{% endmacro %}