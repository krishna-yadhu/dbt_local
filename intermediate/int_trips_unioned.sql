with green as (
    select * from {{ ref('stg_green_tripdata') }}
),

yellow as (
    select * from {{ ref('stg_yellow_tripdata') }}
),

unioned as (
    select * from green
    union all
    select * from yellow
),

with_trip_id as (
    select
        md5(concat(
            vendor_id,
            pickup_datetime,
            dropoff_datetime,
            pickup_location_id,
            dropoff_location_id,
            total_amount
        )) as trip_id,
        *
    from unioned
),

deduplicated as (
    select *
    from (
        select *,
               row_number() over (partition by trip_id order by pickup_datetime) as rn
        from with_trip_id
    )
    where rn = 1
)

select *
from deduplicated
