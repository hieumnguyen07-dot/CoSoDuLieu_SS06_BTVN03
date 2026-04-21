CREATE DATABASE hotel_management;
USE hotel_management;

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(200) NOT NULL
);

CREATE TABLE Hotels (
    hotel_id INT AUTO_INCREMENT PRIMARY KEY,
    star_rating INT NOT NULL
);

CREATE TABLE Booking (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    hotel_id INT NOT NULL,
    total_price DECIMAL(18,2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Users(customer_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Users (customer_name) VALUES 
('Khách Hàng Tốt'),
('Kẻ Gian Lận'),
('Khách Vãng Lai');

INSERT INTO Hotels (star_rating) VALUES (3), (4), (5);

INSERT INTO Booking (user_id, hotel_id, total_price, status) VALUES
(1, 3, 5000000, 'COMPLETED'), (1, 3, 5000000, 'COMPLETED'),
(1, 3, 5000000, 'COMPLETED'), (1, 3, 5000000, 'COMPLETED'),
(1, 3, 5000000, 'COMPLETED'), (1, 3, 5000000, 'COMPLETED'),
(1, 3, 5000000, 'COMPLETED'), (1, 3, 5000000, 'COMPLETED'),
(1, 3, 5000000, 'COMPLETED'), (1, 3, 5000000, 'CANCELLED');
INSERT INTO Booking (user_id, hotel_id, total_price, status) VALUES
(2, 3, 5000000, 'COMPLETED'), (2, 3, 5000000, 'COMPLETED'),
(2, 3, 5000000, 'COMPLETED'), (2, 3, 5000000, 'COMPLETED'),
(2, 3, 5000000, 'COMPLETED'), (2, 3, 5000000, 'CANCELLED'),
(2, 3, 5000000, 'CANCELLED'), (2, 3, 5000000, 'CANCELLED'),
(2, 3, 5000000, 'CANCELLED'), (2, 3, 5000000, 'CANCELLED'),
(2, 3, 5000000, 'CANCELLED'), (2, 3, 5000000, 'CANCELLED');

INSERT INTO Booking (user_id, hotel_id, total_price, status) VALUES
(3, 3, 5000000, 'CANCELLED'), (3, 3, 5000000, 'CANCELLED'),
(3, 3, 5000000, 'CANCELLED'), (3, 3, 5000000, 'CANCELLED'),
(3, 3, 5000000, 'CANCELLED'), (3, 3, 5000000, 'CANCELLED');

SELECT 
    u.user_id,
    u.user_name,
    COUNT(*) AS 'Tổng Số Đơn Đã Đặt',
    SUM(CASE WHEN b.status = 'CANCELLED' THEN 1 ELSE 0 END) AS 'Số Đơn Bị Hủy'
FROM customer c
JOIN Booking b ON u.user_id = b.user_id
GROUP BY c.customer_id, c.customer_name
HAVING 
    COUNT(*) >= 10 
    AND SUM(CASE WHEN b.status = 'CANCELLED' THEN 1 ELSE 0 END) > 5;