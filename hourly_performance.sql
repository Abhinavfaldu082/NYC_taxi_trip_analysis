-- This query identifies the busiest and most profitable hours of the day.
SELECT
    pickup_hour,
    COUNT(vendorid) AS number_of_trips,
    ROUND(AVG(total_amount)::numeric, 2) AS average_fare,
    ROUND(AVG(tip_percentage)::numeric, 2) AS average_tip_percentage
FROM
    trips
GROUP BY
    pickup_hour
ORDER BY
    number_of_trips DESC;