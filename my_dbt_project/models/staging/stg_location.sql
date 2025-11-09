-- models/staging/stg_location.sql
-- Staging model cho location data từ iplocation table

select distinct
    farm_fingerprint(concat(
        coalesce(country_name, ''),
        coalesce(region_name, ''),
        coalesce(city_name, '')
    )) as location_key,
    country_name as country_short_name,
    country_name,
    region_name,
    city_name
from `secure-wonder-475603-v6.my_raw_dataset.iplocation`
where country_name is not null 
  and region_name is not null 
  and city_name is not null

