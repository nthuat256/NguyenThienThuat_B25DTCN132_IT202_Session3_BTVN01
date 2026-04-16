-- anh ấy update giá chỉ còn 90% cho bảng products nhưng không đặt sản phẩm  cần update nên hệ thống đã cập nhật giá của tất cả đều giảm giá 10%
create database products;
use products;
create table products(
pro_id int primary key,
pro_name varchar(100),
category varchar(50),
originalPrice decimal(18,2)
); 
insert into products (pro_id,pro_name,category,originalPrice)
values
(1,'ip 15','electronics',20000000),
(2,'samsug','electronics',15000000),
(3,'water','food',10000),
(4,'milk','food',28000);
update products
set originalPrice = originalPrice*0.9
where category = 'electronics';