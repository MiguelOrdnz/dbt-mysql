{% macro mysql5__escape_single_quotes(expression) -%}
{{ expression | replace("'","''") }}
{%- endmacro %}
