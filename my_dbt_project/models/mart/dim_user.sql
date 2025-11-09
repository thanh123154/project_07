-- models/mart/dim_user.sql

with dim_user_null_handle as (
    select distinct
        to_hex(md5(cast(r.device_id as string))) as user_id,
        r.resolution as resolution,
        r.email_address as email_address
    from `secure-wonder-475603-v6.my_raw_dataset.raw_layer` r
    where r.device_id is not null
),

dim_user_undefined_value as (
    select
        '-1' as user_id,
        'XNA' as resolution,
        'XNA' as email_address
)

select * from dim_user_null_handle
union all
select * from dim_user_undefined_value
