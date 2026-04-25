CREATE DATABASE MINI_MART;
USE MINI_MART;


CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    address TEXT,
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);


CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(15, 2) CHECK (price >= 0),
    stock INT DEFAULT 0 CHECK (stock >= 0)
);


CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    `status` ENUM('completed', 'cancelled') DEFAULT 'completed',
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
);


CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(15, 2),
    CONSTRAINT fk_detail_order FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_detail_product FOREIGN KEY (product_id) REFERENCES products(id)
);
INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyễn Văn An', '0912345678', 'Hà Nội', 'VIP'),
('Trần Thị Bình', '0987654321', 'Đà Nẵng', 'VIP'),
('Lê Văn Cường', '0901122334', 'TP.HCM', 'Normal'),
('Phạm Minh Đức', '0933445566', 'Hải Phòng', 'Normal'),
('Hoàng Lan Anh', '0977889900', 'Cần Thơ', 'Normal'),
('Đỗ Hùng Dũng', '0866554433', 'Hà Nội', 'Normal'), 
('Lý Tiểu Long', '0855443322', 'Quảng Ninh', 'Normal'); 

INSERT INTO products (product_name, category, price, stock) VALUES
('Sữa tươi Vinamilk', 'Đồ uống', 35000, 100),
('Nước ngọt Coca-Cola', 'Đồ uống', 10000, 50),
('Bánh mì gối', 'Thực phẩm', 25000, 20),
('Mì tôm Hảo Hảo', 'Thực phẩm', 4500, 200),
('Trứng gà (vỉ 10)', 'Thực phẩm', 32000, 15),
('Bột giặt Omo', 'Hóa mỹ phẩm', 150000, 30),
('Dầu gội Clear', 'Hóa mỹ phẩm', 120000, 10),
('Kem đánh răng PS', 'Hóa mỹ phẩm', 30000, 0), 
('Cà phê Trung Nguyên', 'Đồ uống', 85000, 12);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-20 08:30:00', 'completed'),
(2, '2026-04-21 09:15:00', 'completed'),
(3, '2026-04-22 14:00:00', 'cancelled'),
(4, '2026-04-23 18:45:00', 'completed'),
(5, '2026-04-24 10:20:00', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES
(1, 1, 2, 70000), (1, 2, 3, 30000), (1, 4, 10, 45000), 
(2, 5, 1, 32000), (2, 10, 2, 170000),                 
(3, 6, 1, 150000),
(4, 7, 1, 120000), (4, 9, 2, 56000),                  
(5, 1, 1, 35000), (5, 3, 2, 50000), (5, 4, 5, 22500),  
(2, 3, 1, 25000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;
