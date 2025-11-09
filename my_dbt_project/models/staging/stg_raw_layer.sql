select
    safe_cast(product_id as int64) as product_id,
    opt.alloy,
    opt.diamond,
    opt.shapediamond,
    opt.stone,
    opt.pearlcolor,
    opt.finish,
    opt.price,
    opt.`category id` as category_id,
    opt.Kollektion as kollektion,
    opt.kollektion_id,
    opt.option_label,
    opt.option_id,
    opt.value_label,
    opt.value_id,
    opt.quality,
    opt.quality_label,
    coalesce(opt.option_id, cast(farm_fingerprint(opt.option_label) as string)) as option_sk
from `secure-wonder-475603-v6.my_raw_dataset.raw_layer`,
     unnest(option) as opt
where safe_cast(product_id as int64) is not null
