
create database ss6_thuchanh;
use ss6_thuchanh;


create table customers (
    customer_id int primary key auto_increment,
    full_name varchar(255),
    city varchar(100)
);

create table products (
    product_id int primary key auto_increment,
    product_name varchar(255),
    price decimal(10,2)
);

create table orders (
    order_id int primary key auto_increment,
    customer_id int,
    order_date date,
    foreign key (customer_id) references customers(customer_id)
);

create table order_details (
    order_detail_id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int,
    unit_price decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into customers (full_name, city) values
('Ngọc Linh', 'TP.HCM'),
('Ngọc Anh', 'TP.HN'),
('Ngọc Mi', 'TP.HCM'),
('Ngọc Hà', 'TP.HN'),
('Ngọc Bình', 'TP.ĐN');

-- ======================================
-- DỮ LIỆU SẢN PHẨM
-- ======================================
insert into products (product_name, price) values
('Áo thun', 200000),
('Quần jean', 400000),
('Giày sneaker', 800000),
('Áo khoác', 600000),
('Mũ', 150000);


insert into orders (customer_id, order_date) values
(1, '2024-01-01'),
(1, '2024-01-02'),
(2, '2024-01-03'),
(3, '2024-01-04'),
(3, '2024-01-05'),
(4, '2024-01-06'),
(5, '2024-01-07'),
(1, '2024-01-08');


insert into order_details (order_id, product_id, quantity, unit_price) values
(1, 1, 5, 200000),
(1, 2, 3, 400000),
(2, 3, 2, 800000),
(3, 1, 10, 200000),
(3, 4, 2, 600000),
(4, 2, 6, 400000),
(5, 3, 4, 800000),
(6, 5, 15, 150000),
(7, 1, 20, 200000),
(8, 2, 5, 400000);


select o.order_id, c.full_name, o.order_date
from orders o
join customers c
on o.customer_id = c.customer_id;
-- CÂU 2: Mỗi đơn hàng gồm sản phẩm nào và số lượng
select o.order_id, p.product_name, od.quantity
from orders o
join order_details od on o.order_id = od.order_id
join products p on od.product_id = p.product_id;


-- CÂU 3: Tổng số đơn hàng trong hệ thống
select count(*) as total_orders
from orders;


-- CÂU 4: Tổng doanh thu toàn hệ thống
select sum(od.quantity * od.unit_price) as total_revenue
from order_details od;


-- CÂU 5: Tổng tiền của mỗi đơn hàng
select o.order_id, sum(od.quantity * od.unit_price) as order_total
from orders o
join order_details od on o.order_id = od.order_id
group by o.order_id;

-- CÂU 6: Tổng tiền mỗi khách hàng đã chi
select c.customer_id, c.full_name, sum(od.quantity * od.unit_price) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
join order_details od on o.order_id = od.order_id
group by c.customer_id, c.full_name;

-- ======================================================
-- CÂU 7: Doanh thu theo từng sản phẩm
select p.product_name, sum(od.quantity * od.unit_price) as product_revenue
from products p
join order_details od on p.product_id = od.product_id
group by p.product_id, p.product_name;

-- CÂU 8: Khách hàng chi tiêu > 5.000.000
select c.customer_id, c.full_name,sum(od.quantity * od.unit_price) as total_spent
from customers c
join orders o on c.customer_id = o.customer_id
join order_details od on o.order_id = od.order_id
group by c.customer_id, c.full_name
having sum(od.quantity * od.unit_price) > 5000000;

-- CÂU 9: Sản phẩm bán ra > 100
select p.product_name, sum(od.quantity) as total_quantity
from products p
join order_details od on p.product_id = od.product_id
group by p.product_id, p.product_name
having sum(od.quantity) > 100;

-- CÂU 10: Thành phố có số đơn hàng > 5
select c.city,count(o.order_id) as total_orders
from customers c
join orders o on c.customer_id = o.customer_id
group by c.city
having count(o.order_id) > 5;
