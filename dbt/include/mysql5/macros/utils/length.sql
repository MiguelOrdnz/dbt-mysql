{% macro mysql5__length(expression) %}

    char_length(
        {{ expression }}
    )

{%- endmacro -%}
