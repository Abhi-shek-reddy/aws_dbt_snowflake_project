{{ config(materialized='incremental', unique_key='LISTING_ID') }}

select
    LISTING_ID,
    HOST_ID,
    COUNTRY,
    CITY,
    PROPERTY_TYPE,
    ROOM_TYPE,
    ACCOMMODATES,
    BEDROOMS,
    PRICE_PER_NIGHT,
    {{ tag("cast(PRICE_PER_NIGHT as int)") }} AS PRICE_PER_NIGHT_TAG,
    CREATED_AT

from {{ ref('bronze_listings') }}

{% if is_incremental() %}
    where CREATED_AT > (select max(CREATED_AT) from {{ this }})
{% endif %}