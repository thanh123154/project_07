-- models/mart/dim_option.sql
-- Dimension table cho options của sản phẩm

with dim_option_null_handle as (
    select distinct
        option_id,
        option_label,
        value_id,
        value_label,
        quality,
        quality_label
    from {{ ref('stg_raw_layer') }}
    where option_id is not null
),

dim_option_undefined_value as (
    select
        '-1' as option_id,
        'XNA' as option_label,
        'XNA' as value_id,
        'XNA' as value_label,
        'XNA' as quality,
        'XNA' as quality_label
)

select * from dim_option_null_handle
union all
select * from dim_option_undefined_value
