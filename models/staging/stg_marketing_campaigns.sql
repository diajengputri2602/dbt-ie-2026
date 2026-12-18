with source as (
    select * from {{ source('raw', 'marketing_campaigns') }}
),

renamed as (
    select
        campaign_id,
        campaign_name,
        campaign_type,
        channel,
        cast(start_date as date) as start_date,
        cast(end_date as date) as end_date,
        budget,
        target_audience,
        expected_impressions,
        actual_impressions,
        clicks,
        conversions,
        status
    from source
)

select * from renamed
