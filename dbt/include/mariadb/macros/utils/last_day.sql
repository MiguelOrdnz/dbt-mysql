{% macro mariadb__last_day(date, datepart) -%}

    {% if datepart == 'month' %}
        last_day({{ date }})
    {% elif datepart == 'quarter' %}
        last_day(
            date_add(
                date_format({{ date }}, concat('%Y-', lpad((quarter({{ date }}) - 1) * 3 + 1, 2, '0'), '-01')),
                interval 2 month
            )
        )
    {% elif datepart == 'year' %}
        cast(date_format({{ date }}, '%Y-12-31') as date)
    {% else %}
        {{ dbt.default_last_day(date, datepart) }}
    {% endif %}

{%- endmacro %}
