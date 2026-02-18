with trips as (

    select *
    from {{ ref('int_trips_unioned') }}

),

monthly as (

    select
        date_trunc('month', pickup_datetime) as revenue_month,
        taxi_type,
        pickup_location_id,
        sum(total_amount) as total_revenue
    from trips
    group by 1, 2, 3

)

select *
from monthly
