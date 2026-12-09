
USE HotelReservationDB;

SELECT
    SUM(amount) AS Total_Revenue,
    COUNT(*) AS Total_Paid_Payments,
    AVG(amount) AS Average_Payment
FROM Payment
WHERE payment_status = 'Paid';

SELECT
    rc.category_name,
    COUNT(r.reservation_id) AS total_bookings
FROM Room_Category rc
INNER JOIN Room rm
    ON rc.category_id = rm.category_id
INNER JOIN Reservation r
    ON rm.room_id = r.room_id
GROUP BY rc.category_id, rc.category_name
ORDER BY total_bookings DESC;

SELECT
    rc.category_name,
    COUNT(r.reservation_id) AS total_bookings
FROM Room_Category rc
INNER JOIN Room rm
    ON rc.category_id = rm.category_id
INNER JOIN Reservation r
    ON rm.room_id = r.room_id
GROUP BY rc.category_id, rc.category_name
HAVING COUNT(r.reservation_id) > 2
ORDER BY total_bookings DESC;

SELECT
    MIN(price_per_night) AS Minimum_Room_Price,
    MAX(price_per_night) AS Maximum_Room_Price
FROM Room;

SELECT
    room_number,
    price_per_night
FROM Room
WHERE price_per_night > (
    SELECT AVG(price_per_night)
    FROM Room
)
ORDER BY price_per_night DESC;

SELECT
    hs.service_name,
    COUNT(rs.reservation_id) AS times_used,
    SUM(rs.quantity) AS total_quantity,
    hs.service_price,
    SUM(hs.service_price * rs.quantity) AS total_service_value
FROM Hotel_Service hs
INNER JOIN Reservation_Service rs
    ON hs.service_id = rs.service_id
GROUP BY
    hs.service_id,
    hs.service_name,
    hs.service_price
ORDER BY total_service_value DESC;

CREATE VIEW vw_guest_reservation_details AS
SELECT
    g.guest_id,
    g.guest_name,
    g.email,
    r.reservation_id,
    rm.room_number,
    rc.category_name,
    r.check_in_date,
    r.check_out_date,
    rs.status_name
FROM Guest g
INNER JOIN Reservation r
    ON g.guest_id = r.guest_id
INNER JOIN Room rm
    ON r.room_id = rm.room_id
INNER JOIN Room_Category rc
    ON rm.category_id = rc.category_id
INNER JOIN Reservation_Status rs
    ON r.status_id = rs.status_id;

SELECT * FROM vw_guest_reservation_details;

CREATE VIEW vw_payment_summary AS
SELECT
    p.payment_id,
    r.reservation_id,
    g.guest_name,
    p.payment_date,
    p.amount,
    p.payment_method,
    p.payment_status
FROM Payment p
INNER JOIN Reservation r
    ON p.reservation_id = r.reservation_id
INNER JOIN Guest g
    ON r.guest_id = g.guest_id;

SELECT * FROM vw_payment_summary;

CREATE INDEX idx_reservation_dates
ON Reservation (check_in_date, check_out_date);

SELECT
    INDEX_NAME,
    COLUMN_NAME,
    SEQ_IN_INDEX
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'HotelReservationDB'
AND TABLE_NAME = 'Reservation'
AND INDEX_NAME = 'idx_reservation_dates';

START TRANSACTION;

INSERT INTO Guest
(guest_name, email, phone, address)
VALUES
('Commit Test Guest', 'commit.test@example.com', '01710000011', 'Dhaka');

COMMIT;

SELECT *
FROM Guest
WHERE email = 'commit.test@example.com';

DELETE FROM Guest
WHERE email = 'commit.test@example.com';

START TRANSACTION;

INSERT INTO Guest
(guest_name, email, phone, address)
VALUES
('Rollback Test Guest', 'rollback.test@example.com', '01710000012', 'Dhaka');

ROLLBACK;

SELECT *
FROM Guest
WHERE email = 'rollback.test@example.com';


SELECT
    rs.status_name,
    COUNT(r.reservation_id) AS total_bookings,
    SUM(r.number_of_guests) AS total_guests
FROM Reservation_Status rs
INNER JOIN Reservation r
    ON rs.status_id = r.status_id
GROUP BY rs.status_id, rs.status_name
ORDER BY total_bookings DESC;
