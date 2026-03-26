{% macro mysql5__array_append(array, new_element) -%}
    {{ exceptions.raise_compiler_error("array_append is not supported in MySQL 5") }}
{%- endmacro %}
