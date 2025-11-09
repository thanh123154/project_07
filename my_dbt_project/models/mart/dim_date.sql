-- models/mart/dim_date.sql

with distinct_dates as (
    select distinct
        safe_cast(r.time_stamp as int64) as epoch_seconds
    from `secure-wonder-475603-v6.my_raw_dataset.raw_layer` r
    where r.time_stamp is not null
),

normalized as (
    select
        epoch_seconds,
        timestamp_seconds(epoch_seconds) as ts
    from distinct_dates
    where epoch_seconds is not null
),

dim_date_null_handle as (
    select
        to_hex(md5(cast(epoch_seconds as string))) as date_id,
        date(ts) as date,
        extract(dayofweek from ts) as day_of_week,
        extract(month from ts) as month
    from normalized
),

dim_date_undefined_value as (
    select
        '-1' as date_id,
        cast(null as date) as date,
        cast(null as int64) as day_of_week,
        cast(null as int64) as month
)

select * from dim_date_null_handle
union all
select * from dim_date_undefined_value
