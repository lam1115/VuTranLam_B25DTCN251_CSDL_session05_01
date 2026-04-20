create database restaurant;
use restaurant;

create table restaurant (
	resID int primary key, 
    restaurantName varchar(255) not null,
    address varchar(255) not null,
    rating decimal(3,1)
);

insert into restaurant values
(1, 'Nhà hàng 1', 'Quận 1', 4.0),
(2, 'Nhà hàng 2', 'Quận 3', 3.0),
(3, 'Nhà hàng 3', 'Quận 1', 5.0),
(4, 'Nhà hàng 4', 'Quận 1', 2.0),
(5, 'Nhà hàng 5', 'Quận 3', 1.0),
(6, 'Nhà hàng 6', 'Quận 1', 6.0);

-- Nguyên nhân gây ra lỗi hiển thị các nhà hàng có đánh giá tệ do quy tắc ưu tiên toán tử trong SQL. Toán tử AND được thực hiện trước toàn tử OR.
	
select restaurantName, address, rating 
from restaurant
where (address = 'Quận 1' OR address = 'Quận 3' ) and rating > 4.0;

