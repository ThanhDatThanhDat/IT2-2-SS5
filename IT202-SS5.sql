CREATE DATABASE SS5;
USE SS5;

-- BÀI 1 : 
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    status ENUM('active', 'inactive') DEFAULT 'active'
);
-- CHÈN DỮ LIỆU MẪU 
INSERT INTO products (product_name, price, stock, status) VALUES
('iPhone 15 Pro Max', 34000000, 50, 'active'),
('Samsung Galaxy S24', 21000000, 30, 'active'),
('Tai nghe Bluetooth ABC', 850000, 100, 'active'),
('Ốp lưng Silicon', 150000, 200, 'inactive'),
('MacBook Air M3', 28000000, 15, 'active'),
('Chuột không dây', 450000, 0, 'inactive');
	-- Yc 1: Lấy toàn bộ sản phẩm đang có trong hệ thống
SELECT * FROM products;
	-- Yc 2: Lấy danh sách sản phẩm đang bán (status = 'active')
SELECT * FROM products 
WHERE status = 'active';
	-- Yc 3: Lấy các sản phẩm có giá lớn hơn 1.000.000
SELECT * FROM products 
WHERE price > 1000000;
	-- Yc 4: Hiển thị danh sách sản phẩm đang bán, sắp xếp theo giá tăng dần
SELECT * FROM products 
WHERE status = 'active' 
ORDER BY price ASC;

-- BÀI 2 : 
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    city VARCHAR(255),
    status ENUM('active', 'inactive') DEFAULT 'active'
);

INSERT INTO customers (full_name, email, city, status) VALUES
(N'Nguyễn Văn A', 'vana@gmail.com', N'TP.HCM', 'active'),
(N'Trần Thị B', 'thib@gmail.com', N'Hà Nội', 'active'),
(N'Lê Văn C', 'vanc@gmail.com', N'Đà Nẵng', 'inactive'),
(N'Phạm Minh D', 'minhd@gmail.com', N'TP.HCM', 'active'),
(N'Hoàng Anh E', 'anhe@gmail.com', N'Hà Nội', 'active'),
(N'Đặng Thu F', 'thuf@gmail.com', N'Hà Nội', 'inactive');

	-- Yc 1: Lấy danh sách tất cả khách hàng
SELECT * FROM customers;
	-- Yc 2: Lấy khách hàng ở TP.HCM
SELECT * FROM customers 
WHERE city = N'TP.HCM';
	-- Yc 3: Lấy khách hàng đang hoạt động (active) và ở Hà Nội
SELECT * FROM customers 
WHERE status = 'active' AND city = N'Hà Nội';
	-- Yc 4: Sắp xếp danh sách khách hàng theo tên (A → Z)
SELECT * FROM customers 
ORDER BY full_name ASC;

-- BÀI 3 : 
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') DEFAULT 'pending'
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 1500000, '2024-08-01', 'completed'),
(2, 6000000, '2024-08-02', 'completed'),
(3, 500000,  '2024-08-03', 'pending'),
(1, 12000000, '2024-08-04', 'completed'),
(4, 2000000, '2024-08-05', 'cancelled'),
(2, 8000000, '2024-08-06', 'completed'),
(5, 4500000, '2024-08-07', 'pending'),
(3, 7000000, '2024-08-08', 'completed');

	-- Yc 1: Lấy danh sách đơn hàng đã hoàn thành (status = 'completed')
SELECT * FROM orders 
WHERE status = 'completed';
	-- Yc 2: Lấy các đơn hàng có tổng tiền > 5.000.000
SELECT * FROM orders 
WHERE total_amount > 5000000;
	-- Yc 3  Hiển thị 5 đơn hàng mới nhất
SELECT * FROM orders 
ORDER BY order_date DESC 
LIMIT 5;
	-- Yc 4: Hiển thị đơn hàng đã hoàn thành, sắp xếp theo tổng tiền giảm dần
SELECT * FROM orders 
WHERE status = 'completed' 
ORDER BY total_amount DESC;

-- BÀI 4 :
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    sold_quantity INT DEFAULT 0, -- Số lượng đã bán
    status ENUM('active', 'inactive') DEFAULT 'active'
);

INSERT INTO products (product_name, price, stock, sold_quantity, status) VALUES
('Sản phẩm A', 1500000, 100, 500, 'active'),
('Sản phẩm B', 2500000, 80, 450, 'active'),
('Sản phẩm C', 1200000, 150, 400, 'active'),
('Sản phẩm D', 500000, 200, 350, 'active'),
('Sản phẩm E', 3000000, 50, 300, 'active'),
('Sản phẩm F', 1800000, 120, 250, 'active'),
('Sản phẩm G', 2200000, 70, 200, 'active'),
('Sản phẩm H', 900000, 300, 180, 'active'),
('Sản phẩm I', 4500000, 40, 150, 'active'),
('Sản phẩm K', 1300000, 110, 120, 'active'),
('Sản phẩm L', 1600000, 90, 100, 'active'),
('Sản phẩm M', 2100000, 60, 90, 'active'),
('Sản phẩm N', 800000, 250, 80, 'active'),
('Sản phẩm O', 3500000, 30, 70, 'active'),
('Sản phẩm P', 1100000, 140, 60, 'active');

	-- Yc 1: Lấy 10 sản phẩm bán chạy nhất
SELECT * FROM products 
ORDER BY sold_quantity DESC 
LIMIT 10;
	-- Yc 2: Lấy 5 sản phẩm bán chạy tiếp theo (bỏ qua 10 sản phẩm đầu)
SELECT * FROM products 
ORDER BY sold_quantity DESC 
LIMIT 5 OFFSET 10;
	-- Yc 3: Hiển thị sản phẩm giá < 2.000.000, sắp xếp theo số lượng bán giảm dần
SELECT * FROM products 
WHERE price < 2000000 
ORDER BY sold_quantity DESC;

-- BÀI 5 : 
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATETIME NOT NULL,
    status ENUM('pending', 'completed', 'cancelled') DEFAULT 'pending'
);

INSERT INTO orders (customer_id, total_amount, order_date, status) VALUES
(1, 1000000, '2024-08-20 08:00:00', 'completed'),
(2, 2000000, '2024-08-20 09:00:00', 'completed'),
(3, 3000000, '2024-08-20 10:00:00', 'cancelled'), -- Đơn bị hủy (sẽ bị lọc bỏ)
(4, 4000000, '2024-08-20 11:00:00', 'pending'),
(5, 5000000, '2024-08-20 12:00:00', 'completed'),
(1, 1500000, '2024-08-20 13:00:00', 'completed'),
(2, 2500000, '2024-08-20 14:00:00', 'pending'),
(3, 3500000, '2024-08-20 15:00:00', 'completed'),
(4, 4500000, '2024-08-20 16:00:00', 'completed'),
(5, 5500000, '2024-08-20 17:00:00', 'completed'),
(1, 1200000, '2024-08-21 08:00:00', 'completed'),
(2, 2200000, '2024-08-21 09:00:00', 'pending'),
(3, 3200000, '2024-08-21 10:00:00', 'completed'),
(4, 4200000, '2024-08-21 11:00:00', 'completed'),
(5, 5200000, '2024-08-21 12:00:00', 'completed'),
(1, 1800000, '2024-08-21 13:00:00', 'cancelled'), -- Đơn bị hủy (sẽ bị lọc bỏ)
(2, 2800000, '2024-08-21 14:00:00', 'completed'),
(3, 3800000, '2024-08-21 15:00:00', 'completed');

-- Trang 1: 5 đơn hàng mới nhất (Mới nhất = Ngày giảm dần)
SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 0;

-- Trang 2: 5 đơn hàng tiếp theo
SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 5;

-- Trang 3: 5 đơn hàng tiếp theo
SELECT * FROM orders 
WHERE status != 'cancelled' 
ORDER BY order_date DESC 
LIMIT 5 OFFSET 10;

-- BÀI 6 : 
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    status ENUM('active', 'inactive') DEFAULT 'active'
);

INSERT INTO products (product_name, price, stock, status) VALUES
('Sản phẩm A', 1200000, 50, 'active'),
('Sản phẩm B', 1500000, 40, 'active'),
('Sản phẩm C', 1800000, 30, 'active'),
('Sản phẩm D', 2000000, 20, 'active'),
('Sản phẩm E', 2200000, 15, 'active'),
('Sản phẩm F', 2500000, 10, 'active'),
('Sản phẩm G', 2800000, 5, 'active'),
('Sản phẩm H', 2900000, 8, 'active'),
('Sản phẩm I', 1100000, 12, 'active'),
('Sản phẩm K', 1300000, 18, 'active'),
('Sản phẩm L', 1400000, 25, 'active'),
('Sản phẩm M', 1600000, 35, 'active'),
('Sản phẩm N', 3500000, 10, 'active'), -- Giá cao hơn khoảng lọc
('Sản phẩm O', 900000, 50, 'active'),  -- Giá thấp hơn khoảng lọc
('Sản phẩm P', 1500000, 20, 'inactive'); -- Trạng thái không hoạt động

-- TRANG 1: 
SELECT * FROM products 
WHERE status = 'active' 
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC 
LIMIT 10 OFFSET 0;

-- TRANG 2: 
SELECT * FROM products 
WHERE status = 'active' 
  AND price BETWEEN 1000000 AND 3000000
ORDER BY price ASC 
LIMIT 10 OFFSET 10;