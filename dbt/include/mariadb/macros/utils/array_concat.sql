{% macro mariadb__array_concat(array_1, array_2) -%}
    json_merge_preserve({{ array_1 }}, {{ array_2 }})
{%- endmacro %}
