{% macro mysql5__bool_or(expression) -%}

    max({{ expression }})

{%- endmacro %}
