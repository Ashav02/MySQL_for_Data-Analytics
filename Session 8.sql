# Task 1 : Create new database tiffin_service_db

create database tiffin_service_db;

use tiffin_service_db;

drop table if exists customers;
create table customers(
	customer_id int,
    customer_name varchar(20) not null,
    area varchar (25) not null,
    plan_type varchar(20) not null,
    primary key (customer_id));

drop table if exists orders;
create table orders(
	order_id int,
    customer_id int not null,
    order_date date not null,
    meal_type varchar (20) not null,
    amount_inr decimal(8,2) not null,
    primary key (order_id),
    foreign key (customer_id) references customers (customer_id));
    
insert into customers
values(1, 'Aarav Mehta',    'Green Park',   'Monthly'),
	  (2, 'Bhavna Shah',    'Lake View',    'Weekly'),
	  (3, 'Chirag Patel',   'Station Road', 'Daily'),
	  (4, 'Divya Nair',     'Hill Colony',  'Monthly'),
	  (5, 'Esha Verma',     'Green Park',   'Weekly'),
	  (6, 'Farhan Qureshi', 'Lake View',    'Daily'),
	  (7, 'Gauri Desai',    'Station Road', 'Monthly'),
	  (8, 'Harsh Joshi',    'Hill Colony',  'Weekly');
    
INSERT INTO orders (order_id, customer_id, order_date, meal_type, amount_inr) VALUES
(101, 1, '2026-11-02', 'Lunch',     120.00),
(102, 1, '2026-11-05', 'Dinner',    150.00),
(103, 1, '2026-11-12', 'Lunch',     120.00),
(104, 1, '2026-11-20', 'Breakfast',  70.00),
(105, 2, '2026-11-03', 'Lunch',     110.00),
(106, 2, '2026-11-10', 'Dinner',    165.00),
(107, 2, '2026-11-17', 'Breakfast',  60.00),
(108, 2, '2026-11-24', 'Lunch',     115.00),
(109, 3, '2026-11-04', 'Breakfast',  65.00),
(110, 3, '2026-11-11', 'Lunch',     130.00),
(111, 3, '2026-11-18', 'Dinner',    180.00),
(112, 4, '2026-11-06', 'Lunch',     125.00),
(113, 4, '2026-11-13', 'Dinner',    160.00),
(114, 4, '2026-11-27', 'Lunch',     125.00),
(115, 5, '2026-11-08', 'Breakfast',  75.00),
(116, 5, '2026-11-15', 'Lunch',     105.00),
(117, 5, '2026-12-01', 'Dinner',    145.00),
(118, 6, '2026-11-09', 'Lunch',      95.00),
(119, 6, '2026-11-22', 'Dinner',    170.00),
(120, 6, '2026-12-02', 'Breakfast',  80.00);    
    
    
# Task 2 : Use Inner Join 

select * from customers;
select * from orders;

select 
	c.customer_name,
    c.area,
    o.order_date, 
    o.meal_type,
    o.amount_inr
from customers as c
inner join orders as o
on c.customer_id = o.customer_id
order by c.customer_name;

# Task 3 : use Left Join 

select * from customers;
select * from orders;

select 
	c.customer_name,
    o.order_id
from customers as c
left join orders as o
on c.customer_id = o.order_id
where o.order_id is null;    

# Task 4 : 

select 
	c.customer_name,
    o.order_id
from customers as c
right join orders as o
on c.customer_id = o.customer_id;
