{% macro mariadb__bool_or(expression) -%}

    max({{ expression }})

{%- endmacro %}
