{% macro mariadb__date(year, month, day) -%}
    {%- set dt = modules.datetime.date(year, month, day) -%}
    {%- set iso_8601_formatted_date = dt.strftime('%Y-%m-%d') -%}
    cast('{{ iso_8601_formatted_date }}' as date)
{%- endmacro %}
