{% macro mysql5__intersect() %}
    {{ exceptions.raise_compiler_error("intersect is not supported in MySQL 5") }}
{% endmacro %}
