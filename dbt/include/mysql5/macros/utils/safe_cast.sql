{% macro mysql5__safe_cast(field, type) %}
    {# MySQL does not support safe_cast natively, so use cast #}
    cast({{ field }} as {{ type }})
{% endmacro %}
