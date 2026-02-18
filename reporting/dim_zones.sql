with taxi_zone_loopup as (
    select * from {{ref(('taxi_zone_lookup'))}}
),

renamed as (
    select 
        locationid as location_id,
        borough,
        zone,
        service_zone
    from taxi_zone_lookup
)

select * from renamed