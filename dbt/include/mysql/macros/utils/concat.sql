{% macro mysql__concat(fields) -%}
    concat({{ fields|join(', ') }})
{%- endmacro %}
