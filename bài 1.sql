create database product_db;
use product_db;

create table category(
id int primary key not null  auto_increment,
name char(225) not null
);

create table product( 
id int primary key not null  auto_increment,
name char(225) not null ,
price decimal (10,2) not null ,
category_id int ,
foreign key (category_id)  references category(id)
);

-- Bài 1 Thêm 3 sản phẩm vào product
insert into category value
 ( 1,"Dây sạc"), 
 (2, " ốp"),
 (3, " cường lực")
 ;
Insert into product ( name, price, category_id)value 
("iphone 11", 20000,1),
("iphone 12", 50000, 2),
("iphone 13", 60000, 3);


-- Bài 2 Cập nhật giá của một sản phẩm đã có

UPDATE product 
SET price = 25000
where id = 1; 

-- BÀI 3 Xóa một sản phẩm

DELETE FROM product 
where id = 3;

-- BÀI 4 Hiển thị tất cả sản phẩm, sắp xếp theo giá

SELECT * FROM product
order by price desc ; 

-- Bài 5 Thống kê số lượng sản phẩm cho từng danh mục

SELECT c.name, COUNT(p.id) as so_luong
FROM category c
LEFT JOIN product p
ON c.id = p.category_id
GROUP BY c.id, c.name;




