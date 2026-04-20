{% set col=["NIGHTS_BOOKED","BOOKING_ID","BOOKING_AMOUNT"] %}

select
{% for  col in col %}
{{ col }}
{% if not loop.last %},
{% endif %}
{% endfor %}
from {{ ref("bronze_bookings")}}
