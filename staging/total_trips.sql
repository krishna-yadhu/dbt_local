SELECT COUNT(*) AS total_trips
FROM dev.int_trips_unioned
WHERE taxi_type = 'green'
  AND pickup_datetime >= '2019-10-01'
  AND pickup_datetime <  '2019-11-01';
