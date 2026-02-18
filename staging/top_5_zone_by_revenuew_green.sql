SELECT
    z.zone,
    SUM(f.total_revenue) AS total_revenue
FROM dev.fct_monthly_zone_revenue f
JOIN dev.taxi_zone_lookup z
    ON f.pickup_location_id = z.locationid
WHERE f.taxi_type = 'green'
  AND EXTRACT(year FROM f.revenue_month) = 2020
GROUP BY z.zone
ORDER BY total_revenue DESC
LIMIT 5;
