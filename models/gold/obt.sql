{# {{ config(
    materialized='table',
    schema='gold'
) }}

{% set configs=[
    {
        "table":"AIRBNB.SILVER.SILVER_BOOKINGS",
        "columns":"silver_bookings.*",
        "alias":"silver_bookings"
    },
    {
        "table":"AIRBNB.SILVER.SILVER_LISTINGS",
        "columns":"silver_listings.HOST_ID,silver_listings.PROPERTY_TYPE,silver_listings.ROOM_TYPE,silver_listings.CITY,silver_listings.BEDROOMS,silver_listings.COUNTRY,silver_listings.ACCOMMODATES,silver_listings.PRICE_PER_NIGHT,silver_listings.CREATED_AT AS LISTING_CREATED_AT",
        "alias":"silver_listings",
        "join_condition":"silver_bookings.listing_id=silver_listings.listing_id"
    },
    {
        "table":"AIRBNB.SILVER.SILVER_HOSTS",
        "columns":"silver_hosts.HOST_NAME,silver_hosts.HOST_SINCE,silver_hosts.IS_SUPERHOST,silver_hosts.RESPONSE_RATE,silver_hosts.RESPONSE_RATE_QUALITY,silver_hosts.CREATED_AT AS HOST_CREATED_AT",
        "alias":"silver_hosts",
        "join_condition":"silver_listings.host_id=silver_hosts.host_id"
    }
]%}

select
{%- for config in configs %}
    {{ config['columns'] }}
    {%- if not loop.last %},{% endif %}
{%- endfor %}

from {{ configs[0]['table'] }} as {{ configs[0]['alias'] }}
{%- for config in configs[1:] %}
left join {{ config['table'] }} as {{ config['alias'] }} on {{ config['join_condition'] }}
{%- endfor %} #}
{{ config(
    materialized='table',
    schema='gold'
) }}

SELECT
    b.*,

    l.HOST_ID,
    l.PROPERTY_TYPE,
    l.ROOM_TYPE,
    l.CITY,
    l.BEDROOMS,
    l.COUNTRY,
    l.ACCOMMODATES,
    l.PRICE_PER_NIGHT,
    l.CREATED_AT AS LISTING_CREATED_AT,

    h.HOST_NAME,
    h.HOST_SINCE,
    h.IS_SUPERHOST,
    h.RESPONSE_RATE,
    h.RESPONSE_RATE_QUALITY,
    h.CREATED_AT AS HOST_CREATED_AT

FROM {{ ref('silver_bookings') }} b

LEFT JOIN {{ ref('silver_listings') }} l
    ON b.LISTING_ID = l.LISTING_ID

LEFT JOIN {{ ref('silver_hosts') }} h
    ON l.HOST_ID = h.HOST_ID