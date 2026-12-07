
USE HotelReservationDB;

INSERT INTO Guest (guest_name, email, phone, address) VALUES
('Rahim Ahmed', 'rahim@gmail.com', '01710000001', 'Dhanmondi, Dhaka'),
('Karim Hasan', 'karim@gmail.com', '01710000002', 'Uttara, Dhaka'),
('Nusrat Jahan', 'nusrat@gmail.com', '01710000003', 'Mirpur, Dhaka'),
('Sakib Hossain', 'sakib@gmail.com', '01710000004', 'Banani, Dhaka'),
('Tania Akter', 'tania@gmail.com', '01710000005', 'Bashundhara, Dhaka'),
('Fahim Rahman', 'fahim@gmail.com', '01710000006', 'Mohammadpur, Dhaka'),
('Mim Chowdhury', 'mim@gmail.com', '01710000007', 'Wari, Dhaka'),
('Rafi Islam', 'rafi@gmail.com', '01710000008', 'Lalbagh, Dhaka'),
('Ayesha Khan', 'ayesha@gmail.com', '01710000009', 'Gulshan, Dhaka'),
('Imran Kabir', 'imran@gmail.com', '01710000010', 'Shantinagar, Dhaka');

INSERT INTO Room_Category (category_name, description) VALUES
('Standard', 'Comfortable standard accommodation'),
('Deluxe', 'Premium room with additional facilities'),
('Executive', 'Luxury room for business travelers'),
('Presidential', 'Highest level of luxury accommodation');

INSERT INTO Room_Type (type_name, max_occupancy, description) VALUES
('Single', 1, 'Room suitable for one guest'),
('Double', 2, 'Room suitable for two guests'),
('Twin', 2, 'Room with two separate beds'),
('Family', 4, 'Room suitable for a family');

INSERT INTO Room (room_number, category_id, room_type_id, price_per_night, room_status) VALUES
('101', 1, 1, 2500.00, 'Available'),
('102', 1, 2, 3500.00, 'Available'),
('103', 1, 3, 3500.00, 'Available'),
('201', 2, 2, 5000.00, 'Available'),
('202', 2, 4, 6500.00, 'Available'),
('203', 2, 3, 5500.00, 'Available'),
('301', 3, 2, 7500.00, 'Available'),
('302', 3, 4, 9000.00, 'Available'),
('401', 4, 2, 15000.00, 'Available'),
('402', 4, 4, 20000.00, 'Available');

INSERT INTO Reservation_Status (status_name) VALUES
('Confirmed'),
('Checked-In'),
('Checked-Out'),
('Cancelled');

INSERT INTO Reservation
(guest_id, room_id, status_id, booking_date, check_in_date, check_out_date, number_of_guests)
VALUES
(1, 1, 1, '2026-11-20', '2026-12-10', '2026-12-12', 1),
(2, 2, 1, '2026-11-21', '2026-12-11', '2026-12-14', 2),
(3, 3, 2, '2026-11-22', '2026-12-01', '2026-12-05', 2),
(4, 4, 1, '2026-11-23', '2026-12-15', '2026-12-18', 2),
(5, 5, 3, '2026-11-24', '2026-11-25', '2026-11-28', 3),
(6, 6, 1, '2026-11-25', '2026-12-20', '2026-12-23', 2),
(7, 7, 2, '2026-11-26', '2026-12-02', '2026-12-06', 2),
(8, 8, 1, '2026-11-27', '2026-12-22', '2026-12-25', 4),
(9, 9, 1, '2026-11-28', '2026-12-24', '2026-12-27', 2),
(10, 10, 4, '2026-11-29', '2026-12-28', '2026-12-30', 3);

INSERT INTO Payment
(reservation_id, payment_date, amount, payment_method, payment_status)
VALUES
(1, '2026-11-30', 5000.00, 'Card', 'Paid'),
(2, '2026-11-30', 10500.00, 'Cash', 'Paid'),
(3, '2026-12-01', 7000.00, 'Mobile Banking', 'Paid'),
(4, '2026-12-01', 15000.00, 'Card', 'Paid'),
(5, '2026-11-25', 13000.00, 'Cash', 'Paid'),
(6, '2026-12-02', 16500.00, 'Card', 'Paid'),
(7, '2026-12-02', 15000.00, 'Mobile Banking', 'Paid'),
(8, '2026-12-03', 27000.00, 'Card', 'Paid'),
(9, '2026-12-03', 45000.00, 'Cash', 'Pending'),
(10, '2026-12-03', 40000.00, 'Mobile Banking', 'Pending');

INSERT INTO Hotel_Service (service_name, service_price, description) VALUES
('Room Service', 300.00, 'Food and beverage delivered to room'),
('Laundry', 200.00, 'Clothes washing and ironing service'),
('Airport Pickup', 1500.00, 'Airport transportation service'),
('Spa', 1200.00, 'Relaxation and wellness treatment'),
('Gym Access', 500.00, 'Access to hotel fitness center'),
('Swimming Pool', 400.00, 'Swimming pool facility'),
('Breakfast', 600.00, 'Daily breakfast service'),
('Car Rental', 2500.00, 'Car rental for local transportation'),
('Extra Bed', 1000.00, 'Additional bed for a guest'),
('City Tour', 2000.00, 'Guided city sightseeing tour');

INSERT INTO Reservation_Service
(reservation_id, service_id, service_date, quantity)
VALUES
(1, 1, '2026-12-10', 2),
(1, 7, '2026-12-10', 1),
(2, 2, '2026-12-11', 1),
(2, 3, '2026-12-11', 1),
(3, 4, '2026-12-02', 1),
(4, 5, '2026-12-15', 2),
(5, 6, '2026-11-26', 1),
(6, 8, '2026-12-20', 1),
(7, 9, '2026-12-03', 1),
(8, 10, '2026-12-22', 2),
(9, 1, '2026-12-24', 1),
(10, 7, '2026-12-28', 3);

SELECT
    g.guest_name,
    r.reservation_id,
    rm.room_number,
    r.booking_date,
    r.check_in_date,
    r.check_out_date,
    rs.status_name
FROM Guest g
INNER JOIN Reservation r
    ON g.guest_id = r.guest_id
INNER JOIN Room rm
    ON r.room_id = rm.room_id
INNER JOIN Reservation_Status rs
    ON r.status_id = rs.status_id
WHERE g.guest_id = 1;

SELECT
    rm.room_number,
    rc.category_name,
    rt.type_name,
    rm.price_per_night,
    rm.room_status
FROM Room rm
INNER JOIN Room_Category rc
    ON rm.category_id = rc.category_id
INNER JOIN Room_Type rt
    ON rm.room_type_id = rt.room_type_id
WHERE rm.room_status = 'Available'
AND rm.room_id NOT IN (
    SELECT r.room_id
    FROM Reservation r
    INNER JOIN Reservation_Status rs
        ON r.status_id = rs.status_id
    WHERE rs.status_name IN ('Confirmed', 'Checked-In')
    AND r.check_in_date < '2026-12-15'
    AND r.check_out_date > '2026-12-10'
);

SELECT
    g.guest_id,
    g.guest_name,
    g.email,
    r.reservation_id,
    r.check_in_date,
    r.check_out_date
FROM Guest g
LEFT JOIN Reservation r
    ON g.guest_id = r.guest_id
ORDER BY g.guest_id;

SELECT
    rc.category_id,
    rc.category_name,
    rm.room_number,
    rm.price_per_night,
    rm.room_status
FROM Room rm
RIGHT JOIN Room_Category rc
    ON rm.category_id = rc.category_id
ORDER BY rc.category_id, rm.room_number;

SELECT
    g.guest_name,
    r.reservation_id,
    rm.room_number,
    rc.category_name,
    rs.status_name,
    p.amount,
    p.payment_status
FROM Reservation r
INNER JOIN Guest g
    ON r.guest_id = g.guest_id
INNER JOIN Room rm
    ON r.room_id = rm.room_id
INNER JOIN Room_Category rc
    ON rm.category_id = rc.category_id
INNER JOIN Reservation_Status rs
    ON r.status_id = rs.status_id
INNER JOIN Payment p
    ON r.reservation_id = p.reservation_id
ORDER BY r.reservation_id;

INSERT INTO Guest
(guest_name, email, phone, address)
VALUES
('Nabila Sultana', 'nabila@gmail.com', '01710000011', 'Banasree, Dhaka');

UPDATE Guest
SET address = 'Gulshan, Dhaka'
WHERE email = 'nabila@gmail.com';

DELETE FROM Guest
WHERE email = 'nabila@gmail.com';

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

SELECT
    rs.status_name,
    COUNT(r.reservation_id) AS total_bookings,
    SUM(r.number_of_guests) AS total_guests
FROM Reservation_Status rs
INNER JOIN Reservation r
    ON rs.status_id = r.status_id
GROUP BY rs.status_id, rs.status_name
ORDER BY total_bookings DESC;
