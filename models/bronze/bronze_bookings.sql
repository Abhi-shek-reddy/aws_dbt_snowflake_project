{# {{config(materialized='incremental')}}

SELECT *
FROM {{ source('staging', 'bookings') }}

{% if is_incremental() %}
WHERE CREATED_AT > (
    SELECT COALESCE(MAX(CREATED_AT), '1900-01-01')
    FROM {{ this }}
)
{% endif %} #}
{{ config(materialized='table') }}

SELECT *
FROM {{ source('staging', 'bookings') }}

WHERE 1=1

{% if is_incremental() %}
AND CREATED_AT > (
    SELECT MAX(CREATED_AT)
    FROM {{ this }}
)
{% endif %}