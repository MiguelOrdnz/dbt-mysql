{% macro mysql5__concat(fields) -%}
    concat({{ fields|join(', ') }})
{%- endmacro %}
