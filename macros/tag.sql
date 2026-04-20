{% macro tag(col) %}
CASE 
WHEN {{col}} <100 THEN 'low'
WHEN {{col}} <1000 THEN 'medium'
ELSE 'high'
END
{% endmacro %}