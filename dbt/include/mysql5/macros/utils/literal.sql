{% macro mysql5__string_literal(value) -%}
    '{{ value }}'
{%- endmacro %}
