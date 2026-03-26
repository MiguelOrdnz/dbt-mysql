{% macro mariadb__safe_cast(field, type) %}
    {# MariaDB does not support safe_cast natively, so use cast #}
    cast({{ field }} as {{ type }})
{% endmacro %}
