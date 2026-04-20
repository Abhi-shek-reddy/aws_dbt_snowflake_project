{% snapshot dim_bookings %}

{{
  config(
    target_schema='gold',
    target_database='AIRBNB',
    unique_key='BOOKING_ID',
    strategy='timestamp',
    updated_at='CREATED_AT'
  )
}}

SELECT * FROM {{ ref('bookings') }}

{% endsnapshot %}