{% macro mariadb__date_trunc(datepart, date) -%}
    {% if datepart == 'year' %}
        date_format({{ date }}, '%Y-01-01')
    {% elif datepart == 'quarter' %}
        date_format({{ date }}, concat('%Y-', lpad((quarter({{ date }}) - 1) * 3 + 1, 2, '0'), '-01'))
    {% elif datepart == 'month' %}
        date_format({{ date }}, '%Y-%m-01')
    {% elif datepart == 'week' %}
        date_sub(date({{ date }}), interval weekday({{ date }}) day)
    {% elif datepart == 'day' %}
        date({{ date }})
    {% elif datepart == 'hour' %}
        date_format({{ date }}, '%Y-%m-%d %H:00:00')
    {% elif datepart == 'minute' %}
        date_format({{ date }}, '%Y-%m-%d %H:%i:00')
    {% elif datepart == 'second' %}
        date_format({{ date }}, '%Y-%m-%d %H:%i:%s')
    {% else %}
        {{ exceptions.raise_compiler_error("Unsupported datepart for date_trunc: " ~ datepart) }}
    {% endif %}
{%- endmacro %}
