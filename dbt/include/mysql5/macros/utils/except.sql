{% macro mysql5__except() %}
    {{ exceptions.raise_compiler_error("except is not supported in MySQL 5") }}
{% endmacro %}
