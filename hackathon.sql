-- tạo database hackathon
CREATE DATABASE hackathon;
USE hackathon;

-- Phần 1: Tạo bảng và yêu cầu cơ bản

-- bảng danh mục
CREATE TABLE Category(
	category_id VARCHAR(10) PRIMARY KEY NOT NULL,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT 
);

-- bảng sản phẩm
CREATE TABLE Product(
	product_id VARCHAR(10) PRIMARY KEY NOT NULL ,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT('Available'),
    category_id VARCHAR(10) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- bảng đơn hàng
CREATE TABLE Orders(
	order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    order_date DATETIME NOT NULL,
    total_amount DECIMAL(15,2) NOT NULL,
    customer_name VARCHAR(100)
);

-- bảng chi tiết đơn hàng
CREATE TABLE Order_detail(
	detail_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    order_id INT NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(12,2) NOT NULL,
    
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

-- Chèn dữ liệu bảng category
INSERT INTO Category(category_id, category_name, description)
VALUES 
	('C01','Coffee','All types of coffee beans and brews'),
    ('C02','Tea & Fruit','Fresh fruit juices and tea'),
    ('C03','Bakery','Cakes and pastries');
    
-- Chèn dữ liệu bảng product
INSERT INTO Product(product_id, product_name, price, status, category_id)
VALUES 
	('P001','Espresso',35000.00,'Available','C01'),
    ('P002','Matcha Latte',45000.00,'Available','C02'),
    ('P003','Tiramisu',55000.00,'Available','C03'),
    ('P004','Cold Brew',50000.00,'Out of Stock','C01'),
    ('P005','Croissant',30000.00,'Available','C03');
    
-- Chèn dữ liệu bảng orders
INSERT INTO Orders(order_id, order_date, total_amount, customer_name)
VALUES
	(1,'2025-01-01 08:30:00',80000.00,'Mr.An'),
    (2,'2025-01-01 09:15:00',45000.00,'Mr.Hoa'),
    (3,'2025-01-02 14:00:00',140000.00,'Mr.Binh'),
    (4,'2025-01-03 10:00:00',35000.00,'Anonymous'),
    (5,'2025-01-03 11:20:00',90000.00,'Mr.Lan');
    
-- Chèn dữ liệu bảng Order_detail
INSERT INTO Order_detail(detail_id, order_id, product_id, quantity, subtotal)
VALUES 
	(1,1,'P001',1,35000.00),
    (2,1,'P004',1,50000.00),
    (3,3,'P002',3,135000.00),
    (4,3,'P001',2,70000.00),
    (5,5,'P003',2,110000.00);
    
-- Chuyển trạng thái status của cold brew sang available
UPDATE Product
SET status = 'Available'
WHERE product_id = 'P004';

-- Tăng giá bán thêm 10% cho tất cả danh mục 'Bakery'
UPDATE Product
SET price = price * 1.1
WHERE category_id = 'C03';

-- Xóa các chi tiết đơn hàng có sluong = 0 hoặc tổng chi tiết < 50000
DELETE FROM Order_detail
WHERE quantity = 0 AND subtotal < 50000;

-- Phần 2: Cơ bản

-- Liệt kê ID,tên,giá của sản phẩm có giá 40000 trở lên và hàng Available
SELECT product_id, product_name
FROM Product
WHERE price > 40000 AND status = 'Available';	-- in ra cả cold brew vì ở trên đã cập nhật cho nó available

-- Lấy thông tin order_id, date, customer_name của khách có tên bắt đầu bằng chữ M
SELECT order_id, order_date, customer_name
FROM Orders
WHERE customer_name = 'M';		-- bảng trống do không có ai có tên bắt đầu bằng chữ M

-- Hiển thị danh sách sản phẩm có name,price sắp xếp theo giá giảm dần
SELECT product_name, price
FROM Product
ORDER BY price DESC;		-- do bên trên giá của danh mục bakery đã tăng 10% nên bảng giá sắp xếp đã khác

-- Lấy 3 đơn hàng mới nhất dựa theo order_date
SELECT * FROM Orders
ORDER BY order_date DESC
LIMIT 3;

-- Hiển thị danh sách sản phẩm bỏ qua 2 spham đầu và lấy 3 spham tiếp theo
SELECT * FROM Product
LIMIT 3 OFFSET 2;

-- Phần 3: Nâng cao

