-- =========================
-- Lab08_schema.sql
-- Quản lý Thư viện
-- =========================

DROP DATABASE IF EXISTS ql_thu_vien;
CREATE DATABASE ql_thu_vien
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
USE ql_thu_vien;

-- ===== categories =====
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- ===== publishers =====
CREATE TABLE publishers (
    publisher_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL UNIQUE
);

-- ===== books =====
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    category_id INT NOT NULL,
    publisher_id INT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    published_year INT,
    stock INT NOT NULL,
    CONSTRAINT fk_books_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT fk_books_publisher
        FOREIGN KEY (publisher_id) REFERENCES publishers(publisher_id),
    CONSTRAINT chk_price CHECK (price > 0),
    CONSTRAINT chk_stock CHECK (stock >= 0)
);

-- ===== members =====
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- ===== loans =====
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    loan_date DATE NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'borrowing',
    CONSTRAINT fk_loans_member
        FOREIGN KEY (member_id)
        REFERENCES members(member_id)
        ON DELETE RESTRICT
);

-- ===== loan_items =====
CREATE TABLE loan_items (
    loan_id INT NOT NULL,
    book_id INT NOT NULL,
    qty INT NOT NULL,
    PRIMARY KEY (loan_id, book_id),
    CONSTRAINT fk_items_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_items_book
        FOREIGN KEY (book_id)
        REFERENCES books(book_id),
    CONSTRAINT chk_qty CHECK (qty > 0)
);

-- ===== INSERT DATA =====
INSERT INTO categories(name) VALUES
('Công nghệ'), ('Khoa học'), ('Kinh tế'), ('Văn học'), ('Thiếu nhi');

INSERT INTO publishers(name) VALUES
('NXB Trẻ'), ('NXB Giáo Dục'), ('O''Reilly Media');

INSERT INTO books(title, category_id, publisher_id, price, published_year, stock) VALUES
('Clean Code',1,3,350000,2008,10),
('Design Patterns',1,3,420000,1994,8),
('Python Basics',1,3,300000,2015,12),
('Vật lý đại cương',2,2,180000,2012,15),
('Hóa học cơ bản',2,2,170000,2010,9),
('Kinh tế vi mô',3,2,200000,2014,7),
('Kinh tế vĩ mô',3,2,220000,2016,6),
('Dế mèn phiêu lưu ký',4,1,90000,2005,20),
('Truyện Kiều',4,1,120000,2000,5),
('Tuổi thơ dữ dội',4,1,150000,2008,4),
('Cổ tích Việt Nam',5,1,80000,2010,25),
('Doraemon',5,1,60000,2018,30),
('Lập trình C',1,2,250000,2011,11),
('SQL căn bản',1,2,230000,2013,10),
('Machine Learning',1,3,500000,2019,3);

INSERT INTO members(full_name, phone) VALUES
('Nguyễn Văn A','0900000001'),
('Trần Thị B','0900000002'),
('Lê Văn C','0900000003'),
('Phạm Thị D','0900000004'),
('Hoàng Văn E','0900000005'),
('Đỗ Thị F','0900000006'),
('Vũ Văn G','0900000007'),
('Bùi Thị H','0900000008');

INSERT INTO loans(member_id, loan_date, due_date, status) VALUES
(1,'2025-01-01','2025-01-10','returned'),
(2,'2025-01-02','2025-01-12','borrowing'),
(3,'2025-01-03','2025-01-13','borrowing'),
(4,'2025-01-04','2025-01-14','returned'),
(5,'2025-01-05','2025-01-15','borrowing'),
(6,'2025-01-06','2025-01-16','borrowing'),
(7,'2025-01-07','2025-01-17','returned'),
(8,'2025-01-08','2025-01-18','borrowing'),
(1,'2025-01-09','2025-01-19','borrowing'),
(2,'2025-01-10','2025-01-20','returned'),
(3,'2025-01-11','2025-01-21','borrowing'),
(4,'2025-01-12','2025-01-22','borrowing');

INSERT INTO loan_items(loan_id, book_id, qty) VALUES
(1,1,1),(1,2,1),(2,3,1),(2,4,2),(3,5,1),
(3,6,1),(4,7,1),(4,8,2),(5,9,1),(5,10,1),
(6,11,2),(6,12,1),(7,13,1),(7,14,1),(8,15,1),
(8,1,1),(9,2,1),(9,3,1),(10,4,1),(10,5,1),
(11,6,1),(11,7,1),(12,8,1),(12,9,1),(12,10,1);
