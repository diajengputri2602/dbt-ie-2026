with source as (
    select * from {{ source('raw', 'products') }}
),

renamed as (
    select
        product_id,
        product_name,
        category_id,
        supplier_id,
        price,
        cost,
        weight_kg,
        dimensions_cm,
        description,
        sku,
        barcode,
        status,
        cast(created_date as date) as created_date,
        is_featured
    from source
)

select * from renamed
