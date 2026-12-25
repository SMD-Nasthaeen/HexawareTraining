USE airline_db;

WITH passenger_report AS (
    SELECT
        b.booking_id,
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
    JOIN seats s ON b.seat_id = s.seat_id
    JOIN flights f ON s.flight_id = f.flight_id
)

SELECT
    flight_id,
    flight_name,
    seat_number,
    passenger_name,
    fare,
    fare_rank,
    dense_fare_rank,

    SUM(fare) OVER (
        PARTITION BY flight_id
        ORDER BY fare DESC, booking_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_revenue

FROM passenger_report
ORDER BY flight_id, fare DESC, booking_id;