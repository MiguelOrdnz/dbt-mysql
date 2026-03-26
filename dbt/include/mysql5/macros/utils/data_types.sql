{% macro mysql5__type_string() %}
    {{ return("char") }}
{% endmacro %}

{% macro mysql5__type_timestamp() %}
    {{ return("datetime") }}
{% endmacro %}

{% macro mysql5__type_float() %}
    {{ return("float") }}
{% endmacro %}

{% macro mysql5__type_numeric() %}
    {{ return(api.Column.numeric_type("numeric", 28, 6)) }}
{% endmacro %}

{% macro mysql5__type_bigint() %}
    {{ return("bigint") }}
{% endmacro %}

{% macro mysql5__type_int() %}
    {{ return("integer") }}
{% endmacro %}

{% macro mysql5__type_boolean() %}
    {{ return("boolean") }}
{% endmacro %}
