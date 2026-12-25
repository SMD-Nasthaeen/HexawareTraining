USE airline_db;

SELECT
    f.flight_id,
    f.flight_name,
    s.seat_number,
    b.passenger_name,
    b.fare,

    (
        SELECT ROUND(AVG(b2.fare), 2)
        FROM bookings b2
        JOIN seats s2 ON b2.seat_id = s2.seat_id
        WHERE s2.flight_id = f.flight_id
    ) AS average_fare

FROM bookings b
JOIN seats s ON b.seat_id = s.seat_id
JOIN flights f ON s.flight_id = f.flight_id

WHERE b.fare > (
    SELECT AVG(b2.fare)
    FROM bookings b2
    JOIN seats s2 ON b2.seat_id = s2.seat_id
    WHERE s2.flight_id = f.flight_id
)

ORDER BY f.flight_id, b.fare DESC, b.booking_id;