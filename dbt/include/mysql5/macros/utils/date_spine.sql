{% macro mysql5__date_spine(datepart, start_date, end_date) %}
    {# MySQL 5.7 does not support CTEs or window functions #}

    select *
    from (
        select
            {{
                dbt.dateadd(
                    datepart,
                    "generated_number - 1",
                    start_date
                )
            }} as date_{{ datepart }}
        from (
            {{ dbt.generate_series(
                dbt.get_intervals_between(start_date, end_date, datepart)
            ) }}
        ) as rawdata
    ) as all_periods
    where date_{{ datepart }} <= {{ end_date }}

{% endmacro %}
