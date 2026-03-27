{% macro mariadb__cast_bool_to_text(field) %}
    cast({{ field }} as char)
{% endmacro %}
