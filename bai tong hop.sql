create table customers(
	customer_id serial primary key,
	full_name varchar(100) not null,
	email varchar(100) unique,
	phone bigint, 
	city varchar(100),
	join_date date
)

create table products(
	product_id serial primary key,
	product_name varchar (100),
	category varchar(20),
	price numeric (15,2) check (price >= 0),
	stock_quantity int check (stock_quantity >= 0)
)

create type status_type as enum ('Pending', 'Delivered','Success');
create table orders(
	order_id serial primary key,
	customer_id serial references customers(customer_id),
	order_date date default current_date,
	total_amount  bigint check (total_amount >= 0),
	status status_type default 'Pending'
)

create table order_detail (
	product_id serial not null references products(product_id),
	order_id serial not null references orders(order_id),
	quantity int check (quantity >= 0),
	price numeric(15,2) check (price >= 0),
	primary key (order_id, product_id)
)

INSERT INTO customers (full_name, email, phone, city, join_date) VALUES
('Nguyễn Văn A', 'nguyenvana@example.com', 84901234567, 'Hà Nội', '2023-01-15'),
('Trần Thị Bích Ngọc', 'bichngoc@example.com', 84987654321, 'Đà Nẵng', '2023-02-10'),
('Lê Quốc Cường', 'quoccuong@example.com', 84901112233, 'TP. Hồ Chí Minh', '2023-03-05'),
('Phạm Minh Anh', 'minhanh@example.com', 84909998877, 'Hải Phòng', '2023-04-20'),
('Lưu Đức Tài', 'ductai@example.com', 84908887766, 'Cần Thơ', '2023-05-12'),
('Võ Thị Thu Hằng', 'thuhang@example.com', 84907776655, 'Huế', '2023-06-18'),
('Nguyễn Thị Mai', 'mainguyen@example.com', 84906665544, 'Bình Dương', '2023-07-22'),
('Đặng Văn Bình', 'vanbinh@example.com', 84905554433, 'Quảng Ninh', '2023-08-30'),
('Hoàng Thị Lan', 'lanhoang@example.com', 84904443322, 'Nha Trang', '2023-09-14'),
('Phan Văn Hùng', 'vanhung@example.com', 84903332211, 'Vũng Tàu', '2023-10-01');


INSERT INTO products (product_name, category, price, stock_quantity) VALUES
-- Danh mục Electronics
('Laptop Dell XPS 13', 'Electronics', 1500.00, 10),
('Chuột Logitech MX Master', 'Electronics', 85.00, 50),
('Bàn phím Razer BlackWidow', 'Electronics', 120.00, 30),
('Tai nghe Sony WH-1000XM4', 'Electronics', 300.00, 20),
('Màn hình Samsung 27 inch', 'Electronics', 250.00, 15),

-- Danh mục Home Appliances
('Tủ lạnh LG Inverter', 'Home Appliances', 800.00, 5),
('Máy giặt Samsung 9kg', 'Home Appliances', 600.00, 8),
('Lò vi sóng Sharp', 'Home Appliances', 150.00, 12),
('Máy hút bụi Philips', 'Home Appliances', 200.00, 10),
('Máy điều hòa Daikin', 'Home Appliances', 900.00, 6),

-- Danh mục Furniture
('Bàn làm việc gỗ sồi', 'Furniture', 350.00, 7),
('Ghế văn phòng Ergonomic', 'Furniture', 180.00, 20),
('Tủ quần áo 3 cánh', 'Furniture', 500.00, 4),
('Giường ngủ Queen size', 'Furniture', 700.00, 3),
('Kệ sách 5 tầng', 'Furniture', 220.00, 9);

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2023-11-01', 1500, 'Pending'),
(2, '2023-11-05', 600, 'Delivered'),
(3, '2023-11-10', 250, 'Success'),
(4, '2023-11-12', 900, 'Pending'),
(5, '2023-11-15', 1200, 'Delivered'),
(6, '2023-11-18', 300, 'Success'),
(7, '2023-11-20', 450, 'Pending'),
(8, '2023-11-22', 800, 'Delivered');

INSERT INTO order_detail (order_id, product_id, quantity, price) VALUES
-- Đơn hàng 1: Laptop Dell XPS 13
(1, 1, 1, 1500.00),

-- Đơn hàng 2: Máy giặt Samsung 9kg
(2, 7, 1, 600.00),

-- Đơn hàng 3: Tai nghe Sony WH-1000XM4 + Chuột Logitech
(3, 4, 1, 300.00),
(3, 2, 2, 85.00),

-- Đơn hàng 4: Máy điều hòa Daikin
(4, 10, 1, 900.00),

-- Đơn hàng 5: Bàn làm việc gỗ sồi + Ghế Ergonomic
(5, 11, 1, 350.00),
(5, 12, 2, 180.00),

-- Đơn hàng 6: Bàn phím Razer BlackWidow
(6, 3, 1, 120.00),

-- Đơn hàng 7: Tủ lạnh LG Inverter + Lò vi sóng Sharp
(7, 6, 1, 800.00),
(7, 8, 1, 150.00),

-- Đơn hàng 8: Giường ngủ Queen size
(8, 14, 1, 700.00);


-- Cập nhật giá sản phẩm thuộc category 'Electronics' tăng 10%
update products set price = price * 1.10 where category = 'Electronics';

-- Cập nhật số điện thoại cho khách hàng có email cụ thể
update customers set phone = 123456789 where email = 'nguyenvana@example.com';
--Cập nhật trạng thái đơn hàng từ 'PENDING' sang 'CONFIRMED'
alter type status_type add value 'Confirmed';
update orders set status = 'Confirmed' where  status = 'Pending'
select * from orders

--Xóa các sản phẩm có số lượng tồn kho = 0
delete from products where stock_quantity = 0
--Xóa khách hàng không có đơn hàng nào
delete from customers 
where customer_id 
not in (select customer_id from orders);

--Tìm khách hàng theo tên (sử dụng ILIKE
select * from customers where full_name ilike '%mai'
select * from customers;

--Lọc sản phẩm theo khoảng giá (sử dụng BETWEEN)
select * from products where price between  500 and 800;
--Tìm khách hàng chưa có số điện thoại (IS NULL)
select * from customers where phone is null;
--Top 5 sản phẩm có giá cao nhất (ORDER BY + LIMIT)
select * from products order by price limit 5;
--Phân trang danh sách đơn hàng (LIMIT + OFFSET)

select * from orders order by order_id limit 2 offset 2;
--Đếm số khách hàng theo thành phố (DISTINCT + COUNT)
SELECT city, COUNT(*) AS so_khach_hang
FROM customers
GROUP BY city;
--Tìm đơn hàng trong khoảng thời gian (BETWEEN với DATE)
select * from orders where order_date between '2023-11-05' and '2023-11-20';
--Sản phẩm chưa được bán (NOT EXISTS)
SELECT p.*
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_detail od
    WHERE od.product_id = p.product_id
);

