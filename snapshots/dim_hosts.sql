{% snapshot dim_hosts %}

{{
    config(
        target_schema='gold',
        unique_key='host_id',
        strategy='check',
        check_cols='all'
    )
}}

select *
from {{ ref('silver_hosts') }}

{% endsnapshot %}