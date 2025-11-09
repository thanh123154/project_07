-- models/mart/dim_location.sql

with dim_location_null_handle as (
    select distinct
        location_key,
        country_short_name,
        country_name,
        region_name,
        city_name
    from {{ ref('stg_location') }}
),

dim_location_undefined_value as (
    select
        -1 as location_key,
        'XNA' as country_short_name,
        'XNA' as country_name,
        'XNA' as region_name,
        'XNA' as city_name
),

combined as (
    select * from dim_location_null_handle
    union all
    select * from dim_location_undefined_value
)

select
    location_key,
    location_key as location_id,  -- Alias để tương thích với fact_sale_order
    country_short_name,
    country_name,
    region_name,
    city_name
from combined
