{% macro mariadb__escape_single_quotes(expression) -%}
{{ expression | replace("'","''") }}
{%- endmacro %}
