-- ==============================================================================
-- PlatinumRx Data Analyst Assignment - Phase 1 (Part A)
-- Hotel Management System Setup
-- ==============================================================================

-- 1. Create Tables
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(50)
);

CREATE TABLE items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100),
    rate DECIMAL(10, 2)
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    room_id INT,
    booking_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE booking_commercials (
    commercial_id INT PRIMARY KEY,
    booking_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- ==============================================================================
-- 2. Insert Sample Data
-- ==============================================================================

-- Insert Users
INSERT INTO users (user_id, name, email) VALUES
(1, 'Alice Smith', 'alice@example.com'),
(2, 'Bob Johnson', 'bob@example.com'),
(3, 'Charlie Brown', 'charlie@example.com');

-- Insert Rooms
INSERT INTO rooms (room_id, room_name) VALUES
(101, 'Deluxe Suite'),
(102, 'Standard Room'),
(103, 'Ocean View Set');

-- Insert Items (To be used in bookings)
INSERT INTO items (item_id, item_name, rate) VALUES
(1, 'Room Service - Breakfast', 150.00),
(2, 'Spa Massage', 400.00),
(3, 'Mini Bar - Snacks', 50.00),
(4, 'Laundry Service', 30.00),
(5, 'Airport Shuttle', 200.00);

-- Insert Bookings (Ensure Nov 2021 dates are present for Q2)
INSERT INTO bookings (booking_id, user_id, room_id, booking_date) VALUES
(1001, 1, 101, '2021-10-15'),
(1002, 2, 102, '2021-11-05'),
(1003, 3, 103, '2021-11-20'),
(1004, 1, 102, '2021-11-28'),
(1005, 2, 101, '2022-01-10'); -- Latest booking for Q1

-- Insert Booking Commercials (Quantities for calculating amounts)
INSERT INTO booking_commercials (commercial_id, booking_id, item_id, quantity) VALUES
(1, 1001, 1, 2),  -- Alice, Oct: 2 Breakfast = 300
(2, 1001, 2, 1),  -- Alice, Oct: 1 Spa = 400 -> Total = 700
(3, 1002, 3, 5),  -- Bob, Nov: 5 Snacks = 250
(4, 1002, 5, 1),  -- Bob, Nov: 1 Shuttle = 200 -> Total = 450
(5, 1003, 2, 3),  -- Charlie, Nov: 3 Spa = 1200 -> Total = 1200
(6, 1004, 2, 1),  -- Alice, Nov: 1 Spa = 400
(7, 1004, 1, 3),  -- Alice, Nov: 3 Breakfast = 450 -> Total = 850
(8, 1005, 5, 2);  -- Bob, Jan: 2 Shuttle = 400 -> Total = 400
