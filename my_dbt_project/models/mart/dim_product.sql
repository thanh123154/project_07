-- models/mart/dim_product.sql
-- Tạo bảng dim_product bằng cách join product_names và raw_layer

with product_base as (
    select
        p.product_id,
        p.product_name
    from {{ ref('stg_product_names') }} p
),

option_base as (
    select distinct
        r.product_id,
        safe_cast(r.option_id as int64) as option_id
    from {{ ref('stg_raw_layer') }} r
),

dim_product_null_handle as (
    select
        pb.product_id,
        pb.product_name,
        ob.option_id
    from product_base pb
    left join option_base ob on pb.product_id = ob.product_id
),

dim_product_undefined_value as (
    select
        -1 as product_id,
        'XNA' as product_name,
        cast(null as int64) as option_id
)

select * from dim_product_null_handle
union all
select * from dim_product_undefined_value
