{{ 
    config(
        materialized="ephemeral",
    )
}}
WITH hosts as
(
    SELECT 
        HOST_ID,
        HOST_NAME,
        HOST_SINCE,
        RESPONSE_RATE_QUALITY,
        HOST_CREATED_AT
    from {{ref("obt")}}
)
select * from hosts