{% macro mariadb__type_string() %}
    {{ return("char") }}
{% endmacro %}

{% macro mariadb__type_timestamp() %}
    {{ return("datetime") }}
{% endmacro %}

{% macro mariadb__type_float() %}
    {{ return("float") }}
{% endmacro %}

{% macro mariadb__type_numeric() %}
    {{ return(api.Column.numeric_type("numeric", 28, 6)) }}
{% endmacro %}

{% macro mariadb__type_bigint() %}
    {{ return("bigint") }}
{% endmacro %}

{% macro mariadb__type_int() %}
    {{ return("integer") }}
{% endmacro %}

{% macro mariadb__type_boolean() %}
    {{ return("boolean") }}
{% endmacro %}
