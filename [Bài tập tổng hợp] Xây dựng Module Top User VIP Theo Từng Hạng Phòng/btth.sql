DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Hotels;
DROP TABLE IF EXISTS Bookings;

CREATE TABLE Users (
	user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE Hotels (
	hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(200) NOT NULL,
    star_rating INT
);

CREATE TABLE Bookings (
	booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    total_price INT,
    status VARCHAR(20)
);


INSERT INTO Users VALUES 
(1,'Nguyễn Văn A'), (2,'Trần Thị B'), (3,'Lê Văn C'), (4,'Phạm Minh D'), (5,'Hoàng Gia E'),
(6,'Vũ Hải F'), (7,'Đặng Thu G'), (8,'Bùi Quang H'), (9,'Đỗ Thùy I'), (10,'Ngô Bảo K'),
(11,'Lý Triều L'), (12,'Phan Nam M'), (13,'Trịnh Văn N'), (14,'Hồ Xuân O'), (15,'Trương Mỹ P'),
(16,'Đinh Quang Q'), (17,'Lương Gia R'), (18,'Võ Văn S'), (19,'Diệp Lan T'), (20,'Cao Minh U');


INSERT INTO Hotels VALUES 
(101,'Sheraton',5), 
(102,'InterContinental',5), 
(103,'Pullman',5), 
(104,'Park Hyatt',5), 
(105,'Marriott',5),
(106,'Novotel',4), 
(107,'Liberty Central',4), 
(108,'Muong Thanh',4), 
(109,'Vissai',4), 
(110,'Edenstar',4),
(111,'Ibis',3), 
(112,'A25 Hotel',3), 
(113,'Little Hanoi',3), 
(114,'Floral Hotel',3), 
(115,'Lavender',3),
(116,'RedDoorz Lux',4), 
(117,'Vinpearl Resort',5), 
(118,'FLC Luxury',5), 
(119,'Boutique Hotel',3), 
(120,'Rex Hotel',5);

INSERT INTO Bookings VALUES 
(1,1,101,30000000,'COMPLETED'),
(2,1,102,25000000,'COMPLETED'), 
(3,1,106,60000000,'COMPLETED'),                           
(4,2,103,55000000,'COMPLETED'),                             
(5,3,101,10000000,'COMPLETED'), 
(6,3,101,-2000000,'COMPLETED'), 
(7,4,117,70000000,'COMPLETED'),                           
(8,5,108,12000000,'COMPLETED'), 
(9,5,109,40000000,'COMPLETED'), 
(10,6,120,45000000,'COMPLETED'), 
(11,6,101,10000000,'COMPLETED'),
(12,7,111,5000000,'PENDING'),                                
(13,8,104,80000000,'COMPLETED'),                            
(14,9,105,15000000,'COMPLETED'), 
(15,9,117,40000000,'COMPLETED'),
(16,10,110,51000000,'COMPLETED'),                            
(17,11,102,20000000,'COMPLETED'),
(18,12,103,10000000,'COMPLETED'),
(19,1,101,5000000,'COMPLETED'),                               
(20,13,120,90000000,'COMPLETED');

SELECT u.user_name, h.star_rating, SUM(b.total_price) AS total_spent
FROM Users u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_price > 0
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_price) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;