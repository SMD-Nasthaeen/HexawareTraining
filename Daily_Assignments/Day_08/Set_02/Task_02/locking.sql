-- Session A - Step 1

USE airline_db;

SELECT CONNECTION_ID();

START TRANSACTION;

SELECT * FROM seats
WHERE seat_id = 5
FOR UPDATE;

INSERT INTO bookings
(seat_id, passenger_name, fare)
VALUES (5, 'Vijay', 4500);

UPDATE seats
SET status = 'BOOKED'
WHERE seat_id = 5;

SELECT * FROM seats
WHERE seat_id = 5;

-- Session B - Step 2

USE airline_db;

SELECT CONNECTION_ID();

CALL book_seat(5, 'Ajay', 5000);

-- Session A - Step 3

COMMIT;

-- Session B - Step 4

SELECT * FROM seats
WHERE seat_id = 5;

SELECT * FROM bookings
WHERE seat_id = 5;