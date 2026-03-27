{% macro mysql__type_string() %}
    {{ return("char") }}
{% endmacro %}

{% macro mysql__type_timestamp() %}
    {{ return("datetime") }}
{% endmacro %}

{% macro mysql__type_float() %}
    {{ return("float") }}
{% endmacro %}

{% macro mysql__type_numeric() %}
    {{ return(api.Column.numeric_type("numeric", 28, 6)) }}
{% endmacro %}

{% macro mysql__type_bigint() %}
    {{ return("bigint") }}
{% endmacro %}

{% macro mysql__type_int() %}
    {{ return("integer") }}
{% endmacro %}

{% macro mysql__type_boolean() %}
    {{ return("boolean") }}
{% endmacro %}
