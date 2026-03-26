{% macro mysql5__generate_series(upper_bound) %}
    {# MySQL 5.7 does not support CTEs, so use derived tables #}

    {% set n = dbt.get_powers_of_two(upper_bound) %}

    select *
    from (
        select

        {% for i in range(n) %}
        p{{i}}.generated_number * power(2, {{i}})
        {% if not loop.last %} + {% endif %}
        {% endfor %}
        + 1
        as generated_number

        from

        {% for i in range(n) %}
        (select 0 as generated_number union all select 1) as p{{i}}
        {% if not loop.last %} cross join {% endif %}
        {% endfor %}
    ) as unioned
    where generated_number <= {{upper_bound}}
    order by generated_number

{% endmacro %}
