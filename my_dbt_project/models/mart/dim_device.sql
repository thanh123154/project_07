-- models/mart/dim_device.sql

with dim_device_null_handle as (
    select distinct
        r.device_id as device_id,
        r.user_agent as user_agent,
        r.resolution as resolution,
        case
            when regexp_contains(lower(r.user_agent), r'iphone|android.*mobile|mobile safari|phone') then 'mobile'
            when regexp_contains(lower(r.user_agent), r'ipad|tablet') then 'tablet'
            when regexp_contains(lower(r.user_agent), r'windows nt|macintosh|linux') then 'desktop'
            when regexp_contains(lower(r.user_agent), r'bot|spider|crawl') then 'bot'
            else 'unknown'
        end as device_type
    from `secure-wonder-475603-v6.my_raw_dataset.raw_layer` r
    where r.device_id is not null
),

dim_device_undefined_value as (
    select
        '-1' as device_id,
        'XNA' as user_agent,
        'XNA' as resolution,
        'XNA' as device_type
)

select * from dim_device_null_handle
union all
select * from dim_device_undefined_value
