{% macro mariadb__array_append(array, new_element) -%}
    json_array_append({{ array }}, '$', {{ new_element }})
{%- endmacro %}
