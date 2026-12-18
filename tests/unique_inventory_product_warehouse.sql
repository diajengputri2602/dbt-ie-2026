select
    product_id,
    warehouse
from {{ ref('stg_inventory') }}
group by
    product_id,
    warehouse
having count(*) > 1
