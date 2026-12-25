CREATE DATABASE IF NOT EXISTS airline_db;
USE airline_db;

CREATE TABLE IF NOT EXISTS flights (
    flight_id INT PRIMARY KEY,
    flight_name VARCHAR(100) NOT NULL,
    source_city VARCHAR(50),
    destination_city VARCHAR(50)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS seats (
    seat_id INT PRIMARY KEY,
    flight_id INT NOT NULL,
    seat_number VARCHAR(10) NOT NULL,
    status ENUM('AVAILABLE', 'BOOKED')
        DEFAULT 'AVAILABLE',
    UNIQUE (flight_id, seat_number),
    FOREIGN KEY (flight_id)
        REFERENCES flights(flight_id)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    seat_id INT NOT NULL UNIQUE,
    passenger_name VARCHAR(100) NOT NULL,
    fare DECIMAL(10,2) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    CHECK (fare > 0),
    FOREIGN KEY (seat_id)
        REFERENCES seats(seat_id)
) ENGINE = InnoDB;

INSERT IGNORE INTO flights VALUES
(101, 'Air India', 'Chennai', 'Delhi'),
(102, 'IndiGo', 'Chennai', 'Mumbai');

INSERT IGNORE INTO seats VALUES
(1, 101, 'A1', 'AVAILABLE'),
(2, 101, 'A2', 'AVAILABLE'),
(3, 101, 'A3', 'AVAILABLE'),
(4, 101, 'A4', 'AVAILABLE'),
(5, 101, 'A5', 'AVAILABLE'),
(6, 102, 'B1', 'AVAILABLE'),
(7, 102, 'B2', 'AVAILABLE'),
(8, 102, 'B3', 'AVAILABLE'),
(9, 102, 'B4', 'AVAILABLE'),
(10, 102, 'B5', 'AVAILABLE');

SELECT * FROM flights;
SELECT * FROM seats;

DROP PROCEDURE IF EXISTS book_seat;

DELIMITER //

CREATE PROCEDURE book_seat(
    IN p_seat_id INT,
    IN p_passenger_name VARCHAR(100),
    IN p_fare DECIMAL(10,2)
)
BEGIN
    DECLARE seat_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Booking failed' AS message;
    END;

    START TRANSACTION;

    SELECT status INTO seat_status
    FROM seats
    WHERE seat_id = p_seat_id
    FOR UPDATE;

    IF seat_status IS NULL THEN
        ROLLBACK;
        SELECT 'Seat not found' AS message;

    ELSEIF seat_status = 'BOOKED' THEN
        ROLLBACK;
        SELECT 'Seat already booked' AS message;

    ELSEIF p_fare IS NULL OR p_fare <= 0 THEN
        ROLLBACK;
        SELECT 'Invalid fare' AS message;

    ELSEIF p_passenger_name IS NULL
        OR TRIM(p_passenger_name) = '' THEN
        ROLLBACK;
        SELECT 'Invalid passenger name' AS message;

    ELSE
        INSERT INTO bookings
        (seat_id, passenger_name, fare)
        VALUES
        (p_seat_id, p_passenger_name, p_fare);

        UPDATE seats
        SET status = 'BOOKED'
        WHERE seat_id = p_seat_id;

        COMMIT;

        SELECT 'Booking successful' AS message;
    END IF;
END //

DELIMITER ;

CALL book_seat(1, 'Arun', 5000);
CALL book_seat(2, 'Kumar', 4500);
CALL book_seat(3, 'Rahul', 5000);
CALL book_seat(4, 'Priya', 3500);

CALL book_seat(6, 'Anand', 6000);
CALL book_seat(7, 'Divya', 6000);
CALL book_seat(8, 'Karthik', 4000);
CALL book_seat(9, 'Meena', 3000);

CALL book_seat(1, 'Vijay', 5500);
CALL book_seat(99, 'Ravi', 4000);
CALL book_seat(5, 'Ajay', -1000);

SELECT * FROM seats;

SELECT
    b.booking_id,
    f.flight_name,
    s.seat_number,
    b.passenger_name,
    b.fare,
    s.status
FROM bookings b
JOIN seats s ON b.seat_id = s.seat_id
JOIN flights f ON s.flight_id = f.flight_id
ORDER BY b.booking_id;