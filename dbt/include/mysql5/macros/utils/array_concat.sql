{% macro mysql5__array_concat(array_1, array_2) -%}
    {{ exceptions.raise_compiler_error("array_concat is not supported in MySQL 5") }}
{%- endmacro %}
