{% snapshot dim_listings %}

{{
    config(
        target_schema='gold',
        unique_key='listing_id',
        strategy='check',
        check_cols='all'
    )
}}

select *
from {{ ref('silver_listings') }}

{% endsnapshot %}