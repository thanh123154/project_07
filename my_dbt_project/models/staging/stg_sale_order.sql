-- models/staging/stg_sale_order.sql
SELECT
  order_id,
  product_id,
  device_id,
  user_id_db,
  store_id,
  ip AS ip_address,
  safe_cast(time_stamp as int64) as time_stamp,
  safe_cast(local_time as int64) as local_time,
  api_version,
  safe_cast(is_paypal as bool) as is_paypal,
FROM `secure-wonder-475603-v6.my_raw_dataset.raw_layer`
WHERE order_id IS NOT NULL
