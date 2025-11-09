-- models/mart/dim_store.sql

with dim_store_null_handle as (
    select distinct
        r.store_id as store_id,
        concat('store', cast(r.store_id as string)) as store_name
    from `secure-wonder-475603-v6.my_raw_dataset.raw_layer` r
    where r.store_id is not null
),

dim_store_undefined_value as (
    select
        '-1' as store_id,
        'XNA' as store_name
)

select * from dim_store_null_handle
union all
select * from dim_store_undefined_value
