create database if not exists b2ss6;
use b2ss6;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES

(1, 'Standard', 500000),
(1, 'Deluxe', 800000),
(1, 'Suite', 1500000),

(2, 'Standard', 400000),
(2, 'Deluxe', 700000),
(2, 'Suite', 1200000),

(3, 'Standard', 300000),
(3, 'Deluxe', 600000);

SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;