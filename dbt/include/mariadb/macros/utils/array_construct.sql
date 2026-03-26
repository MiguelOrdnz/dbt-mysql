{% macro mariadb__array_construct(inputs, data_type) -%}
    {% if inputs | length > 0 %}
    json_array({{ inputs | join(', ') }})
    {% else %}
    json_array()
    {% endif %}
{%- endmacro %}
