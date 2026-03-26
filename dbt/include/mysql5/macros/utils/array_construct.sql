{% macro mysql5__array_construct(inputs, data_type) -%}
    {{ exceptions.raise_compiler_error("array_construct is not supported in MySQL 5") }}
{%- endmacro %}
