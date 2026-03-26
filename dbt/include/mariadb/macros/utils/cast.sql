{% macro mariadb__cast(field, type) %}
    cast({{ field }} as {{ type }})
{% endmacro %}
