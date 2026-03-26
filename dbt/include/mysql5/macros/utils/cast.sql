{% macro mysql5__cast(field, type) %}
    cast({{ field }} as {{ type }})
{% endmacro %}
