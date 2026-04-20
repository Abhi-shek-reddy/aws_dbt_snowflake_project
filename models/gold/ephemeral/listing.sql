{{ 
    config(
        materialized="ephemeral",
    )
}}
WITH listings as
(
    SELECT 
        LISTING_ID,
        PROPERTY_TYPE,
        ROOM_TYPE,
        CITY,
        COUNTRY,
        CREATED_AT,
        LISTING_CREATED_AT
    from {{ref("obt")}}
)
select * from listings