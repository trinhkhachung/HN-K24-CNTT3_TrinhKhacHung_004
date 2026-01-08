-- ma de 04- Trinh Khac Hung

DROP DATABASE IF EXISTS hkthon;
CREATE DATABASE hkthon;
USE hkthon;

create table users (
    user_id varchar(5) primary key,
    user_name varchar(100) not null,
    user_email varchar(100) not null unique,
    user_phone varchar(15) not null unique
);

create table products (
    product_id varchar(5) primary key,
    product_name varchar(150) not null,
    product_price decimal(10,2) not null,
    stock_quantity int not null
);

create table orders (
    order_id int primary key auto_increment,
    user_id varchar(5) not null,
    order_date date not null,
    total_price decimal(10,2) not null,
    order_status varchar(20) not null,
    foreign key (user_id) references users(user_id)
);

create table order_detail (
    order_detail_id int primary key auto_increment,
    order_id int not null,
    product_id varchar(5) not null,
    quantity int not null,
    unit_price decimal(10,2) not null,
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into users values
('U001','nguyễn văn an','an.nguyen@gmail.com','0912345678'),
('U002','trần thị bích','bich.tran@gmail.com','0923456789'),
('U003','lê hoàng minh','minh.le@gmail.com','0934567890'),
('U004','phạm thu hà','ha.pham@gmail.com','0945678901'),
('U005','võ quốc huy','huy.vo@gmail.com','0956789012');

insert into products values
('P001','áo thun nam',199000,50),
('P002','quần jean nữ',399000,40),
('P003','giày sneaker',899000,30),
('P004','túi xách thời trang',599000,20),
('P005','đồng hồ đeo tay',1299000,15);

insert into orders (order_id,user_id,order_date,total_price,order_status) values
(1,'U001','2025-03-01',1098000,'completed'),
(2,'U002','2025-03-02',399000,'completed'),
(3,'U003','2025-03-03',1798000,'processing'),
(4,'U001','2025-03-04',599000,'cancelled'),
(5,'U004','2025-03-05',1299000,'pending');

insert into order_detail values
(1,1,'P001',2,199000),
(2,2,'P003',1,899000),
(3,3,'P002',1,399000),
(4,4,'P005',1,1299000),
(5,5,'P004',1,599000);

-- 3
update users set user_phone = '096532628'where user_id = 'u003';

-- 4
update orders set order_status = 'cancelled' where order_id = 3;

-- 5
delete from orders where order_status = 'cancelled' and order_date < '2025-03-04';

-- 6
select order_id, order_date, order_status from orders where order_status = 'completed' and order_date > '2025-03-01';

-- 7
select user_name, user_phone, user_email from users where user_phone like '09%';

-- 8 
select order_id, user_id, order_date from orders order by order_date desc;

-- 9 
select * from orders where order_status = 'completed' limit 3;

-- 10
select user_id, user_name from users limit 3 offset 2;

-- 11
select o.order_id, u.user_name, o.order_date, o.total_price
from orders o
join users u on o.user_id = u.user_id
where o.order_status = 'completed';

-- 12
select p.product_id, p.product_name, od.order_id
from products p
left join order_detail od on p.product_id = od.product_id;

-- 13 
select order_status, count(*) as total_order
from orders
group by order_status;

-- 14
select user_id, count(*) as count_order
from orders
group by user_id
having count(*) >= 2;

-- 15 
select order_id, order_date, total_price
from orders
where total_price > (
    select avg(total_price) from orders
);

    


