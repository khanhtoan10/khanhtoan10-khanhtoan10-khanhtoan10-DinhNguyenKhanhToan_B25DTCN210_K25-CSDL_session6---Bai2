CREATE DATABASE IF NOT EXISTS bt2;
USE bt2;

CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    room_name VARCHAR(255),
    price_per_night DECIMAL(15, 2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Phòng Đơn Tiêu Chuẩn', 500000),
(1, 'Phòng Đôi Hướng Biển', 850000),
(1, 'Phòng VIP Tổng Thống', 2500000),
(2, 'Phòng Studio', 1200000),
(2, 'Phòng Family', 1800000),
(3, 'Phòng Dorm', 200000);

SELECT 
    hotel_id, 
    MIN(price_per_night) AS min_price
FROM 
    Rooms
GROUP BY 
    hotel_id;