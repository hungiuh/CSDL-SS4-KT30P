-- DDL – ĐỊNH NGHĨA DỮ LIỆU 
create database ShopManager;
use ShopManager;
create table Categories(
category_id int primary key auto_increment,
category_name varchar(50) not null

);
create table Products(
product_id int primary key auto_increment,
product_name varchar(50) not null,
price decimal(12,2) check(price > 0),
stock int check(stock >= 0),
category_id int,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);
-- Thêm dữ liệu
insert into Categories(category_id, category_name)
value(null,'điện tử'),(null,'thời trang');

insert into Products(product_id, product_name, price, stock, category_id)
value(null,'iPhone 15', 25000000, 10, 1),
(null,'Samsung S23', 20000000, 5, 1),
(null,'Áo sơ mi nam', 500000, 50, 2),
(null,'Giày thể thao', 1200000, 20, 2);

-- Cập nhật

SET SQL_SAFE_UPDATES = 0;
update Products

set price = 26000000 where product_name = 'iPhone 15';

update Products
set stock = stock + 10 where category_id = 1;

--  Xóa
delete from Products where product_id = 4;
delete from Products where price < 1000000;

-- Lệnh SELECT (Truy vấn)
select* from Products;

select product_id, product_name, price, stock, category_id
from Products where stock > 15;

select product_id, product_name, price, stock, category_id
from Products where price >= 1000000 and price <= 25000000;

select product_id, product_name, price, stock, category_id 
from Products where product_name != 'iPhone 15' and stock >0;

select product_id, product_name, price, stock, category_id 
from Products where category_id != 1 and price > 500000;