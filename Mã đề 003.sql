DROP DATABASE IF EXISTS SanDauGiaTrucTiep;
CREATE DATABASE SanDauGiaTrucTiep;
USE SanDauGiaTrucTiep;

-- Phẩn 1:
CREATE TABLE Users (
	user_id VARCHAR(5) PRIMARY KEY UNIQUE,
	full_name VARCHAR(100),
	email VARCHAR(100) UNIQUE,
	phone VARCHAR(15),
	account_type VARCHAR(50),
	join_date DATE  
);

CREATE TABLE Auction_Items (
	item_id VARCHAR(5) PRIMARY KEY UNIQUE,
	item_name VARCHAR(100) UNIQUE,
	category VARCHAR(50),
	start_price DECIMAL(15,2),
	end_time DATETIME,
	status VARCHAR(20)
);

CREATE TABLE Bids (
	bid_id INT PRIMARY KEY AUTO_INCREMENT,
	item_id VARCHAR(5),
	user_id VARCHAR(5),
	bid_amount DECIMAL(15,2),
	bid_time DATETIME,
    FOREIGN KEY (item_id) REFERENCES Auction_Items (item_id),
    FOREIGN KEY (user_id) REFERENCES Users (user_id)
);

CREATE TABLE Winners (
	winner_id INT PRIMARY KEY AUTO_INCREMENT,
	item_id VARCHAR(5),
	user_id VARCHAR(5),
	final_price DECIMAL(15,2),
	win_date DATE,
    FOREIGN KEY (item_id) REFERENCES Auction_Items (item_id),
    FOREIGN KEY (user_id) REFERENCES Users (user_id)
);

INSERT INTO Users
VALUES
	('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
	('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
	('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
	('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items
VALUES
	('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
	('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
	('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
	('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids
VALUES
	(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
	(2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
	(3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
	(4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
	(5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');

-- Câu 4
UPDATE Auction_Items
SET start_price = start_price*1.15
WHERE item_id = 'I01';

-- Câu 5
UPDATE Users
SET account_type = 'VIP'
WHERE user_id = 'U02';

-- Câu 6
DELETE FROM Bids
WHERE bid_amount < 15000000;

-- Câu 7
ALTER TABLE Bids
ADD CONSTRAINT amount_check CHECK (bid_amount > 0);

-- Câu 8
UPDATE Auction_Items
SET status = DEFAULT
WHERE status = 'Active';

-- Câu 9
ALTER TABLE Users
ADD location VARCHAR(100);

-- Phần 2:
-- Câu 10
SELECT * FROM Auction_Items
WHERE category IN ('Tech', 'Jewelry');

-- Câu 11
SELECT full_name, email FROM Users
WHERE full_name LIKE '%A%';

-- Câu 12
SELECT item_id, item_name, end_time FROM Auction_Items
ORDER BY end_time ASC;

-- Câu 13
SELECT * FROM Auction_Items
ORDER BY start_price DESC
LIMIT 3;

-- Câu 14
SELECT item_name, category FROM Auction_Items
LIMIT 2 OFFSET 1;

-- Câu 15
UPDATE Auction_Items
SET start_price = start_price*0.9
WHERE HOUR(end_time) < 12;

-- Câu 17 (em chả chắc cái này là đúng nên phần này em code bừa vì câu hỏi câu 17 quá khó hiểu hoặc em hiểu sai. Mong thầy giải đáp cho em câu này ngày mai)
DELETE bi, a FROM Bids AS bi
JOIN Auction_Items AS a
ON bi.item_id = a.item_id
WHERE status = 'Canceled';

-- Phần 3:
-- Câu 18
SELECT bi.bid_id, u.full_name, a.item_name, bi.bid_amount
FROM Bids AS bi
JOIN Users AS u
ON bi.user_id = u.user_id
JOIN Auction_Items AS a
ON bi.item_id = a.item_id
WHERE a.status = 'Active';

-- Câu 19
SELECT u.full_name, a.item_name, bi.bid_amount
FROM Auction_Items AS a
JOIN Bids AS bi
ON a.item_id = bi.item_id
JOIN Users AS u
ON bi.user_id = u.user_id