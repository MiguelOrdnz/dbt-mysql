{% macro mysql__length(expression) %}

    char_length(
        {{ expression }}
    )

{%- endmacro -%}
