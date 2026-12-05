CREATE DATABASE HotelReservationDB;

USE HotelReservationDB;
CREATE TABLE Guest (
    guest_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Room_Category (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE Room_Type (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(50) NOT NULL UNIQUE,
    max_occupancy INT NOT NULL CHECK (max_occupancy > 0),
    description VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE Room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    category_id INT NOT NULL,
    room_type_id INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL CHECK (price_per_night > 0),
    room_status VARCHAR(20) NOT NULL DEFAULT 'Available',
    FOREIGN KEY (category_id) REFERENCES Room_Category(category_id),
    FOREIGN KEY (room_type_id) REFERENCES Room_Type(room_type_id)
) ENGINE=InnoDB;

CREATE TABLE Reservation_Status (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Reservation (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    status_id INT NOT NULL,
    booking_date DATE NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    number_of_guests INT NOT NULL CHECK (number_of_guests > 0),
    CHECK (check_out_date > check_in_date),
    FOREIGN KEY (guest_id) REFERENCES Guest(guest_id),
    FOREIGN KEY (room_id) REFERENCES Room(room_id),
    FOREIGN KEY (status_id) REFERENCES Reservation_Status(status_id)
) ENGINE=InnoDB;

CREATE TABLE Payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    payment_date DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
) ENGINE=InnoDB;

CREATE TABLE Hotel_Service (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL UNIQUE,
    service_price DECIMAL(10,2) NOT NULL CHECK (service_price >= 0),
    description VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE Reservation_Service (
    reservation_id INT NOT NULL,
    service_id INT NOT NULL,
    service_date DATE NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    PRIMARY KEY (reservation_id, service_id, service_date),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id),
    FOREIGN KEY (service_id) REFERENCES Hotel_Service(service_id)
) ENGINE=InnoDB;
