{% macro mariadb__length(expression) %}

    char_length(
        {{ expression }}
    )

{%- endmacro -%}
