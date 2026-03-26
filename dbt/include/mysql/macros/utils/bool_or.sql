{% macro mysql__bool_or(expression) -%}

    max({{ expression }})

{%- endmacro %}
