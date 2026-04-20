{{ config(materialized='incremental',unique_key='HOST_ID')}}
select 
HOST_ID,
REPLACE(HOST_NAME,' ','') AS HOST_NAME,
HOST_SINCE,
IS_SUPERHOST AS IS_SUPERHOST,
RESPONSE_RATE,
CASE 
WHEN RESPONSE_RATE > 90 THEN 'VERY GOOD'
WHEN RESPONSE_RATE > 80 THEN 'GOOD'
WHEN RESPONSE_RATE > 60 THEN 'AVERAGE'
ELSE 'BAD'
END AS RESPONSE_RATE_QUALITY,
CREATED_AT AS CREATED_AT
from {{ref('bronze_hosts')}}

{% if is_incremental() %}
    where CREATED_AT > (select max(CREATED_AT) from {{ this }})
{% endif %}