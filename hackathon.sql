CREATE DATABASE IF NOT EXISTS hackathon;
USE hackathon;


-- Xóa bảng 
DROP TABLE IF EXISTS borrows;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

-- Tạo bảng 
CREATE TABLE users (
	user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) NOT NULL
);

CREATE TABLE categories (
	category_id VARCHAR(5) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) UNIQUE NOT NULL 
);

CREATE TABLE books (
	book_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(100) UNIQUE NOT NULL,
    category_id VARCHAR(5)  NOT NULL,
    price DECIMAL (10,2) NOT NULL, -- Giá đền bù nếu mất 
    stock INT NOT NULL, -- số lượng tồn kho
    FOREIGN KEY (category_id) REFERENCES categories (category_id)
);

CREATE TABLE borrows (
	borrow_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
	user_id VARCHAR(5) NOT NULL,
	book_id VARCHAR(5) NOT NULL,
	status VARCHAR(20) , -- 'Borrowing' , 'Returned' , -- 'Lost'
    borrow_date DATE,
    FOREIGN KEY (user_id) REFERENCES users (user_id),
    FOREIGN KEY (book_id) REFERENCES books (book_id)
);

-- Chèn dữ liệu 
INSERT INTO users (user_id, full_name, email, phone) VALUES 
('U01','Nguyễn Văn An' , 'a@m.com','0912345678'),
('U02','Trần Thị Bích' , 'b@m.com','0923456789'),
('U03','Lê Hoàng Minh' , 'mi@m.com','0934567890'),
('U04','Phạm Thu Hà' , 'h@m.com','0945678901'),
('U05','Võ Quốc Huy' , 'hu@gmail.com','0956789012');

INSERT INTO categories (category_id, category_name) VALUES 
('C01' , 'IT'),
('C02' , 'Literature'),
('C03' , 'Science'),
('C04' , 'History');

INSERT INTO books (book_id, title, category_id,price,stock) VALUES 
('B01' , 'Clean Code' , 'C01' , '250000.00' , ' 10'),
('B02' , 'Design Pattern' , 'C01' , '300000.00' , ' 5'),
('B03' , 'Tat Den' , 'C02' , '50000.00' , ' 20'),
('B04' , 'Universe' , 'C03' , '150000.00' , ' 8'),
('B05' , 'Sapiens' , 'C04' , '200000.00' , ' 15');

INSERT INTO borrows (user_id, book_id, status, borrow_date) VALUES 
('U01' , 'B01' , 'Borrowing' , '2025-10-01'),
('U02' , 'B03' , 'Returned' , '2025-10-02'),
('U01' , 'B02' , 'Returned' , '2025-10-03'),
('U04' , 'B05' , 'Lost' , '2025-10-04'),
('U05' , 'B01' , 'Borrowing' , '2025-10-05');

UPDATE users 
SET phone = '0999999999'
WHERE user_id = 'U03';

UPDATE books 
SET stock = stock + 10 , price = price * 1.05
WHERE title = 'Sapiens';

DELETE FROM borrows 
WHERE status = 'Returned' AND borrow_date < '2025-10-03';

-- Phan 2

-- cau 6
SELECT 
	book_id,
    title,
    price
FROM books 
WHERE price BETWEEN 100000 AND 250000 AND stock > 0; 

-- cau 7
SELECT 
	full_name,
    email 
FROM users 
WHERE full_name LIKE 'Nguyen%';

-- cau 8
SELECT
	borrow_id,
    user_id,
    borrow_date
FROM borrows 
ORDER BY borrow_date DESC; 

-- cau 9
SELECT * FROM books
WHERE price 
ORDER BY price DESC 
LIMIT 3;

-- Cau 10
SELECT 
	title,
    stock
FROM books 
LIMIT 2 OFFSET 2; 

-- PHAN 3

-- cau 11 
SELECT 
	br.borrow_id,
    u.full_name,
    b.title,
    br.borrow_date
FROM borrows br 
JOIN users u ON u.user_id = br.user_id
JOIN books b ON b.book_id = br.book_id 
WHERE status = 'Borrowing';

-- cau 12 
SELECT 
	c.category_name,
    b.title 
FROM categories c
LEFT JOIN books b ON b.category_id = c.category_id; 

-- cau 13 (em chua lam duoc)
SELECT 
	status,
    COUNT(*) AS total_borrows
FROM books 
WHERE EXISTS (SELECT * FROM borrows);

-- cau 14  (em chua lam duoc)
SELECT 
	full_name
FROM users WHERE COUNT(*) >= (SELECT COUNT(user_id) FROM borrows);

-- cau 15
SELECT 
	b1.book_id,
    b1.title,
    b1.price 
FROM books b1 WHERE b1.price > (SELECT AVG(price) FROM books); 

-- cau 16
SELECT 
	full_name,
    phone
FROM users u
JOIN borrows br ON u.user_id = br.user_id
JOIN books b ON br.book_id = b.book_id
WHERE title = 'Clean Code'; 







