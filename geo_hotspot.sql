-- This query finds the top 10 most popular pickup locations.
SELECT
    "PULocationID" AS pickup_location_id,
    COUNT(vendorid) AS number_of_trips
FROM trips
GROUP BY
    pickup_location_id
ORDER BY number_of_trips DESC
LIMIT 10;