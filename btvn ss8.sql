CREATE DATABASE Retail_Store;
USE Retail_Store;

-- Tạo bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock_quantity INT
);

-- Tạo bảng Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

-- Tạo bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

---------------------------------------------------------
-- CÁC TRUY VẤN THỐNG KÊ (COUNT, SUM, AVG, MIN, MAX)
---------------------------------------------------------

-- 1. Tổng số sản phẩm
SELECT COUNT(*) AS Total_products
FROM Products;

-- 2. Tổng doanh thu từ đơn hàng
SELECT SUM(total_amount) AS Total_revenue
FROM Orders;

-- 3. Giá bán trung bình của sản phẩm
SELECT AVG(price) AS Average_price
FROM Products;

-- 4. Đơn hàng giá trị lớn nhất
SELECT MAX(total_amount) AS max_order_amount
FROM Orders;

-- 5. Đơn hàng giá trị nhỏ nhất
SELECT MIN(total_amount) AS min_order_amount
FROM Orders;

-- 6. Số khách hàng đến từ Hà Nội
SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hà Nội';

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(12,2),
    hire_date DATE
);

---------------------------------------------------------
-- CÁC TRUY VẤN THỐNG KÊ NHÂN VIÊN
---------------------------------------------------------

-- 1. Tổng số nhân viên
SELECT COUNT(*) AS number_of_employees
FROM Employees;

-- 2. Tổng lương hàng tháng của công ty
SELECT SUM(salary) AS Total_monthly_salary
FROM Employees;

-- 3. Lương trung bình của nhân viên
SELECT AVG(salary) AS Average_salary
FROM Employees;

-- 4. Lương cao nhất
SELECT MAX(salary) AS high_salary
FROM Employees;

-- 5. Lương thấp nhất
SELECT MIN(salary) AS low_salary
FROM Employees;

-- 6. Ngày vào làm sớm nhất (nhân viên lâu năm nhất)
SELECT MIN(hire_date) AS Early_hire_date
FROM Employees;

-- 7. Tổng lương của phòng IT
SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200),
    author VARCHAR(100),
    publish_year INT,
    pages INT
);

-- Bảng BorrowingRecords (Lịch sử mượn sách)
CREATE TABLE BorrowingRecords (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT,
    loan_date DATE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

---------------------------------------------------------
-- 2. CÁC TRUY VẤN THỐNG KÊ
---------------------------------------------------------

-- 1. Tổng số đầu sách
SELECT COUNT(*) AS Total_books
FROM Books;

-- 2. Tổng số trang của toàn thư viện
SELECT SUM(pages) AS Total_pages_in_library
FROM Books;

-- 3. Số trang trung bình của một cuốn sách
SELECT AVG(pages) AS Average_pages_per_book
FROM Books;

-- 4. Năm xuất bản của cuốn sách cũ nhất
SELECT MIN(publish_year) AS old_book_year
FROM Books;

-- 5. Năm xuất bản của cuốn sách mới nhất
SELECT MAX(publish_year) AS new_book_year
FROM Books;

-- 6. Ngày mượn đầu tiên được ghi nhận
SELECT MIN(loan_date) AS first_borrow_date
FROM BorrowingRecords;

-- 7. Số lượng sách xuất bản sau năm 2000
SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publish_year > 2000;


CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200),
    category VARCHAR(100),
    price DECIMAL(12,2)
);

-- Bảng Orders (Đơn hàng)
CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(12,2)
);

---------------------------------------------------------
-- 2. CÁC TRUY VẤN THỐNG KÊ THEO YÊU CẦU
---------------------------------------------------------

-- 1. Đếm số lượng sản phẩm trong mỗi danh mục
SELECT category, COUNT(*) AS so_san_pham
FROM Products
GROUP BY category;

-- 2. Tổng doanh thu cho mỗi khách hàng
SELECT customer_id, SUM(total_amount) AS Total_spent
FROM Orders
GROUP BY customer_id;

-- 3. Thống kê nhiều hàm tổng hợp theo danh mục sản phẩm
SELECT 
    category,
    COUNT(*) AS product_count,
    AVG(price) AS gia_trung_binh,
    MAX(price) AS gia_toi_da,
    MIN(price) AS gia_toi_thieu
FROM Products
GROUP BY category;

-- 4. Khách hàng có tổng chi tiêu > 1000
SELECT 
    customer_id,
    SUM(total_amount) AS Total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;

-- 5. Liệt kê danh mục có hơn 5 sản phẩm
SELECT 
    category,
    COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;

-- 6. Tìm 3 khách hàng có tổng chi tiêu cao nhất (tăng dần)
SELECT 
    customer_id,
    SUM(total_amount) AS Total_spent
FROM Orders
GROUP BY customer_id
ORDER BY Total_spent ASC
LIMIT 3;


CREATE TABLE Sales (
    transaction_id INT,
    transaction_date DATE,
    customer_id INT,
    total_amount DECIMAL(10,2)
);

---------------------------------------------------------
-- 2. CHÈN DỮ LIỆU MẪU
---------------------------------------------------------

INSERT INTO Sales (transaction_id, transaction_date, customer_id, total_amount) VALUES
(101, '2023-10-02', 21, 75000.00),
(102, '2023-10-02', 35, 120000.00),
(103, '2023-10-03', 42, 350000.00),
(104, '2023-10-05', 21, 55000.00),
(105, '2023-10-07', 50, 210000.00),
(106, '2023-10-10', 35, 85000.00),
(107, '2023-10-11', 61, 450000.00),
(108, '2023-10-15', 21, 150000.00),
(109, '2023-10-18', 73, 95000.00),
(110, '2023-10-20', 42, 25000.00),
(111, '2023-10-22', 50, 320000.00),
(112, '2023-10-25', 21, 110000.00),
(113, '2023-10-27', 88, 180000.00),
(114, '2023-10-29', 35, 65000.00),
(115, '2023-10-30', 91, 295000.00);

---------------------------------------------------------
-- 3. TRUY VẤN THỐNG KÊ
---------------------------------------------------------

---------------------------------------------------------
-- A. TỔNG QUAN DOANH THU
---------------------------------------------------------

-- 1. Tổng doanh thu trong tháng
SELECT SUM(total_amount) AS Total_revenue
FROM Sales;

-- 2. Tổng số giao dịch
SELECT COUNT(*) AS Total_transactions
FROM Sales;

---------------------------------------------------------
-- B. PHÂN TÍCH GIÁ TRỊ HÓA ĐƠN
---------------------------------------------------------

-- 3. Giá trị hóa đơn trung bình
SELECT AVG(total_amount) AS Average_bill_value
FROM Sales;

-- 4. Giá trị hóa đơn cao nhất
SELECT MAX(total_amount) AS Highest_bill_value
FROM Sales;

-- 5. Giá trị hóa đơn thấp nhất
SELECT MIN(total_amount) AS Lowest_bill_value
FROM Sales;

---------------------------------------------------------
-- C. PHÂN TÍCH HOẠT ĐỘNG BÁN HÀNG
---------------------------------------------------------

-- 6. Ngày diễn ra giao dịch đầu tiên
SELECT MIN(transaction_date) AS First_transaction_date
FROM Sales;

-- 7. Ngày diễn ra giao dịch cuối cùng
SELECT MAX(transaction_date) AS Last_transaction_date
FROM Sales;


CREATE TABLE DangKyGoi (
    ma_dang_ky INT,
    ma_khach_hang INT,
    ten_goi VARCHAR(50),   -- 'Cơ Bản', 'Tiêu Chuẩn', 'Cao Cấp'
    phi_hang_thang DECIMAL(10,2),
    ngay_bat_dau DATE
);

---------------------------------------------------------
-- 2. CHÈN DỮ LIỆU MẪU
---------------------------------------------------------

INSERT INTO DangKyGoi (ma_dang_ky, ma_khach_hang, ten_goi, phi_hang_thang, ngay_bat_dau) VALUES
(1, 101, 'Cơ Bản',      99000.00, '2022-01-15'),
(2, 102, 'Cao Cấp',     259000.00, '2021-06-20'),
(3, 103, 'Tiêu Chuẩn',  179000.00, '2023-03-10'),
(4, 101, 'Tiêu Chuẩn',  179000.00, '2023-05-20'),
(5, 104, 'Cao Cấp',     259000.00, '2021-11-01'),
(6, 102, 'Tiêu Chuẩn',  179000.00, '2023-01-30'),
(7, 105, 'Cơ Bản',      99000.00, '2023-08-12'),
(8, 104, 'Cao Cấp',     259000.00, '2022-11-01'),
(9, 102, 'Cơ Bản',      99000.00, '2023-09-05'),
(10,104, 'Tiêu Chuẩn',  179000.00, '2023-02-15'),
(11,101, 'Cao Cấp',     259000.00, '2023-10-01');

---------------------------------------------------------
-- 3. TRUY VẤN PHÂN TÍCH DỮ LIỆU
---------------------------------------------------------

---------------------------------------------------------
-- NHIỆM VỤ 1: PHÂN TÍCH HIỆU SUẤT THEO GÓI DỊCH VỤ
---------------------------------------------------------

SELECT 
    ten_goi AS ten_goi_dich_vu,
    COUNT(*) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu
FROM DangKyGoi
GROUP BY ten_goi;

---------------------------------------------------------
-- NHIỆM VỤ 2: XÂY DỰNG HỒ SƠ KHÁCH HÀNG "VIP"
---------------------------------------------------------

SELECT
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang;


CREATE TABLE ChiTietDonHang (
    ma_chi_tiet INT,
    ma_don_hang INT,
    ten_san_pham VARCHAR(100),
    so_luong INT,
    don_gia DECIMAL(10,2),
    thanh_tien DECIMAL(10,2)
);

---------------------------------------------------------
-- 2. CHÈN DỮ LIỆU MẪU
---------------------------------------------------------

INSERT INTO ChiTietDonHang (ma_chi_tiet, ma_don_hang, ten_san_pham, so_luong, don_gia, thanh_tien) VALUES
(1, 1001, 'Cà Phê Sữa', 2, 29000.00, 58000.00),
(2, 1001, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(3, 1002, 'Trà Đào Cẩm Sả', 1, 45000.00, 45000.00),
(4, 1003, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(5, 1004, 'Trà Sữa Trân Châu Đường Đen', 2, 55000.00, 110000.00),
(6, 1005, 'Bạc Xỉu', 1, 35000.00, 35000.00),
(7, 1006, 'Cà Phê Sữa', 3, 29000.00, 87000.00),
(8, 1006, 'Trà Chánh Gừng Mật Ong', 1, 42000.00, 42000.00),
(9, 1007, 'Trà Đào Cẩm Sả', 2, 45000.00, 90000.00),
(10, 1008, 'Trà Sữa Trân Châu Đường Đen', 1, 55000.00, 55000.00),
(11, 1009, 'Cà Phê Sữa', 1, 29000.00, 29000.00),
(12, 1010, 'Trà Chánh Gừng Mật Ong', 1, 42000.00, 42000.00);

---------------------------------------------------------
-- 3. NHIỆM VỤ 1: BÁO CÁO HIỆU SUẤT SẢN PHẨM
---------------------------------------------------------

SELECT
    ten_san_pham AS ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham;


CREATE TABLE DonHang (
    ma_don_hang INT,
    ma_khach_hang INT,
    ngay_dat_hang DATE,
    tong_gia_tri DECIMAL(12,2)
);

---------------------------------------------------------
-- 2. CHÈN DỮ LIỆU MẪU
---------------------------------------------------------

INSERT INTO DonHang (ma_don_hang, ma_khach_hang, ngay_dat_hang, tong_gia_tri) VALUES
(1, 101, '2023-01-20', 350000.00),
(2, 102, '2023-02-10', 1250000.00),
(3, 103, '2023-02-15', 180000.00),
(4, 101, '2023-03-05', 450000.00),
(5, 104, '2023-03-22', 850000.00),
(6, 102, '2023-04-11', 980000.00),
(7, 105, '2023-04-18', 250000.00),
(8, 101, '2023-05-25', 220000.00),
(9, 103, '2023-06-01', 320000.00),
(10,104, '2023-06-30', 1500000.00),
(11,102, '2023-07-14', 750000.00),
(12,101, '2023-08-09', 650000.00),
(13,106, '2023-09-01', 2800000.00),
(14,103, '2023-09-20', 250000.00),
(15,102, '2023-10-10', 1150000.00),
(16,104, '2023-11-05', 450000.00),
(17,101, '2023-11-28', 150000.00),
(18,102, '2023-12-15', 2100000.00);

---------------------------------------------------------
-- 3. BƯỚC 1: TỔNG HỢP DỮ LIỆU KHÁCH HÀNG
---------------------------------------------------------

SELECT
    ma_khach_hang,
    SUM(tong_gia_tri) AS tong_chi_tieu,
    COUNT(*) AS tong_so_don_hang,
    AVG(tong_gia_tri) AS chi_tieu_trung_binh,
    MIN(ngay_dat_hang) AS ngay_dau_tien,
    MAX(ngay_dat_hang) AS ngay_gan_nhat
FROM DonHang
GROUP BY ma_khach_hang;