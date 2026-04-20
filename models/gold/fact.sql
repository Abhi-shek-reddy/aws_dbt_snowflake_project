{{ config(
    materialized='table',
    schema='gold'
) }}

SELECT
    b.BOOKING_ID,
    b.LISTING_ID,
    l.HOST_ID,
    b.TOTAL_AMOUNT AS total_amount,
    b.SERVICE_FEE

FROM {{ ref('silver_bookings') }} b

LEFT JOIN {{ ref('silver_listings') }} l
    ON b.LISTING_ID = l.LISTING_ID

LEFT JOIN {{ ref('silver_hosts') }} h
    ON l.HOST_ID = h.HOST_ID