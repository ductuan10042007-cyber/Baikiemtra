CREATE DATABASE quanlysandau;

USE quanlysandau;
-- tạo bảng
CREATE TABLE Users (
    user_id      VARCHAR(5)   PRIMARY KEY UNIQUE,
    full_name    VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    phone        VARCHAR(15)  NOT NULL,
    account_type VARCHAR(50)  NOT NULL,
    join_date    DATE         NOT NULL
);

CREATE TABLE Auction_Items (
    item_id     VARCHAR(5)    PRIMARY KEY,
    item_name   VARCHAR(100)  NOT NULL UNIQUE,
    category    VARCHAR(50)   NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time    DATETIME      NOT NULL,
    status      VARCHAR(20)   NOT NULL
);

CREATE TABLE Bids (
    bid_id     INT AUTO_INCREMENT PRIMARY KEY,
    item_id    VARCHAR(5)    NOT NULL,
    user_id    VARCHAR(5)    NOT NULL,
    bid_amount DECIMAL(15,2) NOT NULL,
    bid_time   DATETIME      NOT NULL,

	FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
	FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Winners (
    winner_id   INT AUTO_INCREMENT PRIMARY KEY,
    item_id     VARCHAR(5)    NOT NULL,
    user_id     VARCHAR(5)    NOT NULL,
    final_price DECIMAL(15,2) NOT NULL,
    win_date    DATE          NOT NULL,
	FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
	FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Thêm dữ liệu vào bảng
INSERT INTO Users (user_id, full_name, email, phone, account_type, join_date) VALUES
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium',  '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com',   '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium',  '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com',  '0909876543', 'Standard', '2025-04-12');

INSERT INTO Auction_Items (item_id, item_name, category, start_price, end_time, status) VALUES
('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');

INSERT INTO Bids (bid_id, item_id, user_id, bid_amount, bid_time) VALUES
(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
(2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
(3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');

-- 4 Sản phẩm 'I01' (Rolex) cực kỳ hot -> tăng giá khởi điểm (start_price) thêm 15%.
UPDATE Auction_Items
SET start_price = start_price * 1.5
WHERE item_id = 'I01';

-- 5 Cập nhật account_type của người dùng 'U02' thành 'VIP'.
UPDATE Users
SET account_type = 'VIP'
WHERE user_id = 'U02';

-- 6 Xóa tất cả các lượt trả giá (Bids) có số tiền nhỏ hơn 15,000,000.
DELETE FROM Bids 
WHERE bid_amount < 15000000;

-- 7 Thêm ràng buộc cho cột bid_amount: số tiền trả giá phải lớn hơn 0.
ALTER TABLE Bids
ADD CONSTRAINT check_amount CHECK(bid_amount > 0);

-- 8 Thiết lập giá trị mặc định cho cột status trong bảng Auction_Items là 'Active'.
ALTER TABLE Auction_Items
MODIFY status  VARCHAR(20) NOT NULL DEFAULT 'Active';

-- 9 Thêm cột location (VARCHAR(100)) vào bảng Users sau khi tạo bảng.
ALTER TABLE Users
ADD COLUMN location VARCHAR(100);

-- 10 Liệt kê tất cả các sản phẩm thuộc danh mục 'Tech' hoặc 'Jewelry'.
SELECT * FROM Auction_Items
WHERE category = 'Tech' OR category = 'Jewelry';

-- 11 Lấy thông tin full_name, email của những người dùng có tên chứa ký tự 'a'.
SELECT full_name, email FROM Users
WHERE full_name LIKE '%a%';

-- 12 Hiển thị danh sách các sản phẩm gồm item_id, item_name, end_time, sắp xếp theo end_time tăng dần.
SELECT item_id, item_name, end_time FROM Auction_Items
ORDER BY end_time ASC;

-- 13 Lấy ra 3 sản phẩm có giá khởi điểm (start_price) cao nhất.
SELECT * FROM Auction_Items
ORDER BY start_price DESC
LIMIT 3;

-- 14 Hiển thị item_name, category từ bảng Auction_Items, bỏ qua sản phẩm đầu tiên và lấy 2 sản phẩm tiếp theo.
SELECT item_name, category FROM Auction_Items
LIMIT 2 OFFSET 1;