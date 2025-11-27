
CREATE TABLE Orders (
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    price DECIMAL(10,2),
    country VARCHAR(50)
);

---------------------------------------------------------
-- 2. CHÈN DỮ LIỆU MẪU
---------------------------------------------------------

INSERT INTO Orders (order_id, product_name, quantity, price, country) VALUES
(1, 'Cà Phê Sữa', 2, 29000.00, 'Vietnam'),
(2, 'Bạc Xỉu', 1, 35000.00, 'Vietnam'),
(3, 'Trà Đào', 3, 45000.00, 'Vietnam'),
(4, 'Trà Sữa', 2, 55000.00, 'Vietnam'),
(5, 'Cà Phê Đen', 1, 25000.00, 'Vietnam'),
(6, 'Trà Chanh', 2, 42000.00, 'Vietnam'),
(7, 'Cà Phê Sữa', 1, 29000.00, 'Thailand'),
(8, 'Trà Sữa', 1, 55000.00, 'Thailand'),
(9, 'Trà Chanh', 2, 42000.00, 'Thailand'),
(10,'Bạc Xỉu', 1, 35000.00, 'Thailand');

---------------------------------------------------------
-- 3. TRUY VẤN THỐNG KÊ
---------------------------------------------------------

-- 3.1 COUNT : Tổng số đơn hàng
SELECT COUNT(*) AS total_orders
FROM Orders;

-- 3.2 SUM : Tổng số lượng sản phẩm đã bán
SELECT SUM(quantity) AS total_quantity_sold
FROM Orders;

-- 3.3 AVG : Giá trung bình của các sản phẩm
SELECT AVG(price) AS average_price
FROM Orders;

-- 3.4 MIN : Giá thấp nhất của sản phẩm
SELECT MIN(price) AS min_price
FROM Orders;

-- 3.5 MAX : Giá cao nhất của sản phẩm
SELECT MAX(price) AS max_price
FROM Orders;

-- 3.6 COUNT + GROUP BY : Đếm số đơn hàng theo từng quốc gia
SELECT country, COUNT(*) AS orders_per_country
FROM Orders
GROUP BY country;

-- 3.7 AVG + GROUP BY : Giá trung bình sản phẩm theo từng quốc gia
SELECT country, AVG(price) AS average_price_per_country
FROM Orders
GROUP BY country;