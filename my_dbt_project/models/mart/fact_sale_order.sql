-- models/mart/fact_sale_order.sql
-- Fact table cho sale orders với foreign keys đến các dimension tables

with base as (
    select
        s.order_id,
        safe_cast(s.product_id as int64) as product_id,
        s.device_id,
        s.user_id_db,
        s.store_id,
        s.ip_address,
        s.time_stamp,
        s.is_paypal,
        s.api_version
    from {{ ref('stg_sale_order') }} s
    where s.order_id is not null
),

-- Join với iplocation để lấy location info
location_mapped as (
    select
        b.*,
        i.country_name,
        i.region_name,
        i.city_name
    from base b
    left join `secure-wonder-475603-v6.my_raw_dataset.iplocation` i
        on b.ip_address = i.ip
),

-- Join với dimension tables để lấy foreign keys
enriched as (
    select
        lm.order_id,
        lm.product_id,
        lm.device_id,
        lm.user_id_db,
        lm.store_id,
        lm.ip_address,
        lm.time_stamp,
        lm.is_paypal,
        lm.api_version,
        dp.product_id as dim_product_id,
        du.user_id as dim_user_id,
        ds.store_id as dim_store_id,
        dd.date_id as dim_date_id,
        dl.location_id as dim_location_id,
        ddev.device_id as dim_device_id,
        cast(farm_fingerprint(
            concat(
                coalesce(cast(lm.order_id as string), ''),
                '-',
                coalesce(cast(lm.product_id as string), ''),
                '-',
                coalesce(cast(lm.device_id as string), ''),
                '-',
                coalesce(cast(lm.time_stamp as string), ''),
                '-',
                coalesce(cast(lm.api_version as string), '')
            )
        ) as string) as fact_sale_order_id
    from location_mapped lm
    left join {{ ref('dim_product') }} dp
        on lm.product_id = dp.product_id
    left join {{ ref('dim_user') }} du
        on to_hex(md5(cast(lm.device_id as string))) = du.user_id
    left join {{ ref('dim_store') }} ds
        on lm.store_id = ds.store_id
    left join {{ ref('dim_date') }} dd
        on to_hex(md5(cast(lm.time_stamp as string))) = dd.date_id
    left join {{ ref('dim_location') }} dl
        on farm_fingerprint(concat(
            coalesce(lm.country_name, ''),
            coalesce(lm.region_name, ''),
            coalesce(lm.city_name, '')
        )) = dl.location_id
    left join {{ ref('dim_device') }} ddev
        on lm.device_id = ddev.device_id
)

select distinct
    fact_sale_order_id,
    order_id,
    coalesce(dim_product_id, product_id) as product_id,
    coalesce(dim_user_id, to_hex(md5(cast(device_id as string)))) as user_id,
    coalesce(dim_store_id, store_id) as store_id,
    coalesce(dim_date_id, to_hex(md5(cast(time_stamp as string)))) as date_id,
    dim_location_id,
    coalesce(dim_device_id, device_id) as device_id,
    is_paypal,
    api_version,
    time_stamp
from enriched
