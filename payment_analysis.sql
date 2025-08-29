-- This query analyzes how payment type affects fare and tip percentage.
SELECT
    payment_type,
    CASE
        WHEN payment_type = 1 THEN 'Credit Card'
        WHEN payment_type = 2 THEN 'Cash'
        WHEN payment_type = 3 THEN 'No Charge'
        WHEN payment_type = 4 THEN 'Dispute'
        ELSE 'Unknown'
    END as payment_method,
    COUNT(vendorid) as number_of_trips,
    ROUND(AVG(tip_percentage)::numeric, 2) AS average_tip_percentage
FROM
    trips
GROUP BY
    payment_type
ORDER BY
    number_of_trips DESC;