{% macro mariadb__split_part(string_text, delimiter_text, part_number) %}

    {% if part_number >= 0 %}
    substring_index(
        substring_index(
            {{ string_text }},
            {{ delimiter_text }},
            {{ part_number }}
        ),
        {{ delimiter_text }},
        -1
    )
    {% else %}
    substring_index(
        substring_index(
            {{ string_text }},
            {{ delimiter_text }},
            {{ part_number }}
        ),
        {{ delimiter_text }},
        1
    )
    {% endif %}

{% endmacro %}
