-- models/staging/stg_product_names.sql
select
  safe_cast(product_id as int64) as product_id,
  trim(cast(product_name as string)) as product_name,
  fetched_at
from `secure-wonder-475603-v6.my_raw_dataset.product_names`
where safe_cast(product_id as int64) is not null
