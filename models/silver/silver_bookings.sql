{{ config(
    materialized='incremental',
    unique_key='BOOKING_ID'
) }}

select
    BOOKING_ID,
    LISTING_ID,
    BOOKING_DATE,
    {{ multiply("BOOKING_AMOUNT", "NIGHTS_BOOKED", 2) }} + CLEANING_FEE + SERVICE_FEE AS TOTAL_AMOUNT,
    BOOKING_STATUS,
    CREATED_AT

from {{ ref('bronze_bookings') }}

{% if is_incremental() %}
    where CREATED_AT > (select max(CREATED_AT) from {{ this }})
{% endif %}