create database shopdb;
use shopdb;

create table Users (
	user_id varchar(5) primary key,
    user_name varchar(100) not null,
    user_email varchar(100) not null unique,
    user_phone varchar(15) not null unique
);

create table Products (
	product_id varchar(5) primary key,
    product_name varchar(150) not null,
    product_price decimal(10,2)  not null,
    stock_quantity int not null
);

create table Orders (
	order_id int primary key auto_increment,
    user_id varchar(5) not null,
    order_date date not null,
    total_price decimal(10,2) not null,
    order_status varchar(20) not null,
    foreign key (user_id) references Users(user_id)
);

create table Order_Details (
    order_detail_id int primary key auto_increment,
    order_id int not null,
    product_id varchar(5) not null,
    quantity int not null,
    unit_price decimal(10,2) not null,
    foreign key (order_id) references Orders(order_id) on delete cascade,
    foreign key (product_id) references Products(product_id)
);

insert into Users values
('U001','Nguyễn Văn An','an.nguyen@gmail.com','0912345678'),
('U002','Trần Thị Bích','bich.tran@gmail.com','0923456789'),
('U003','Lê Hoàng Minh','minh.le@gmail.com','0934567890'),
('U004','Phạm Thu Hà','ha.pham@gmail.com','0945678901'),
('U005','Võ Quốc Huy','huy.vo@gmail.com','0956789012');

insert into Products values
('P001','Áo thun nam',199000,50),
('P002','Quần jean nữ',399000,40),
('P003','Giày sneaker',899000,30),
('P004','Túi xách thời trang',599000,20),
('P005','Đồng hồ đeo tay',1299000,15);

insert into Orders values
(1,'U001','2025-03-01',398000,'Completed'),
(2,'U002','2025-03-02',899000,'Completed'),
(3,'U003','2025-03-03',399000,'Processing'),
(4,'U001','2025-03-04',2598000,'Cancelled'),
(5,'U004','2025-03-05',1797000,'Pending');

insert into Order_Details values
(1,1,'P001',2,199000),
(2,2,'P003',1,899000),
(3,3,'P002',1,399000),
(4,4,'P005',2,1299000),
(5,5,'P004',3,599000);

-- update
update Users 
set user_phone = '096532628'
where user_id = 'U003';

update Orders
set order_status = 'Cancelled'
where order_id = 3;

-- delete
delete from Orders
where order_status = 'Cancelled'
and order_date < '2025-03-04';

-- select 
select order_id, order_date, order_status
from Orders
where order_status = 'Completed'
and order_date > '2025-03-01';

select user_name, user_phone, user_email
from Users
where user_phone like '09%';

select order_id, user_id, order_date
from Orders
order by order_date desc;

select *
from Orders
where order_status = 'Completed'
limit 3;

select user_id, user_name
from Users
limit 3 offset 2;

-- hien thi danh sach va chi lay nhung don hang co order_status = 'Completed'.
select o.order_id, u.user_name, o.order_date, o.total_price
from Orders o
join Users u on o.user_id = u.user_id
where o.order_status = 'Completed';

-- tính tổng va hiên thị 2 cột orderstatus và total ỏder
select order_status, count(*) as total_order
from Orders
group by order_status;