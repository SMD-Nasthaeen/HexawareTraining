USE airline_db;

SELECT
    f.flight_id,
    f.flight_name,
    s.seat_number,
    b.passenger_name,
    b.fare,

    RANK() OVER (
        PARTITION BY f.flight_id
        ORDER BY b.fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        PARTITION BY f.flight_id
        ORDER BY b.fare DESC
    ) AS dense_fare_rank

FROM bookings b

JOIN seats s
ON b.seat_id = s.seat_id

JOIN flights f
ON s.flight_id = f.flight_id

ORDER BY
    f.flight_id,
    b.fare DESC,
    b.booking_id;