CREATE DATABASE ShopManager;
USE ShopManager;
CREATE TABLE Categories(
	category_id int primary key auto_increment,
    category_name varchar(100) not null
);
CREATE TABLE Products(
	product_id int primary key auto_increment,
    product_name varchar(100) not null,
    price int not null,
    stock int not null,
    category_id int not null,
    FOREIGN KEY (Category) REFERENCES Category(CategoryID)
);
-- PHẦN 2
-- 1. Thêm dữ liệu
INSERT INTO Categorys
Value 
(1 , 'Điện tử'),
(2 , 'Thời trang');
INSERT INTO Products
Value 
(1 , 'IPhone 15' , 'Gía : 25000000 ' , 'Kho: 10 ' , 'Danh mục: 1 '),
(1 , 'Samsung S23' , 'Gía : 20000000 ' , 'Kho: 5 ' , 'Danh mục: 1 '),
(1 , 'Áo sơ mi thể thao' , 'Gía : 12000000 ' , 'Kho: 10 ' , 'Danh mục: 1 ');
-- 2. Cập nhật
UPDATE Product
SET stock = stock + 10
Where category = 1;
-- 3. Xóa
DELETE FROM Product
Where Product_id = 4;
DELETE FROM Product 
Where price < 1000000
-- 4. Lệnh SELECT(Truy vấn)
-- ●	Lấy ra tất cả sản phẩm có trong bảng Products. 
SELECT *
FROM Product;
-- ●	Lấy ra tất cả các danh mục sản phẩm trong bảng Categories 
SELECT c.category_id, c.category_name
FROM category c;
-- ●	Lấy các danh mục đã có sản phẩm 
-- ●	Lấy các sản phẩm gồm các thông tin mã, tên, giá sản phẩm
select p.pro_id, p.pro_name, p.price, p.stock * 2 as 'new_price'
from products p; 
-- ●	Lấy ra giá trị sản phẩm lớn nhất, nhỏ nhất, trung bình, tổng 

