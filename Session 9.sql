use tiffin_service_db;

# Task 1 : Create a table delivery_partners
drop table if exists delivery_partners;
create table delivery_partners(
	partner_id int,
    partner_name varchar (20) not null,
    manager_id int,
    primary key (partner_id),
    foreign key (manager_id) references delivery_partners (partner_id));
    
insert into delivery_partners
values(1, 'Imran Sheikh',   NULL),
	  (2, 'Jaya Menon',     NULL),
	  (3, 'Kabir Singh',    1),
	  (4, 'Leela Iyer',     1),
	  (5, 'Manoj Rathod',   2),
	  (6, 'Nisha Kapoor',   2),
	  (7, 'Omkar Pillai',   3),
	  (8, 'Pooja Bhatt',    3);
      
select * from delivery_partners;
	
# Query 

select 
	d.partner_name,
    dp.partner_name as Manager_Name
from delivery_partners as d
left join delivery_partners as dp
on dp.partner_id = d.manager_id;

# Task 2 : create table "meal_types" and delivery_slots

create table meal_types(
	meal_type_id int,
    meal_type_name varchar(20) not null unique,
    primary key (meal_type_id));

insert into meal_types
values(1, 'Veg'),
	  (2, 'Jain'),
      (3, 'Diet');

create table delivery_slots(
	slot_id int,
    slot_name varchar (20) not null unique);

insert into delivery_slots
values(1, 'Lunch'),
	  (2, 'Dinner');

# Query 2 : Cross join
select 
	m.meal_type_name,
    ds.slot_name
from meal_types as m
cross join delivery_slots as ds
order by m.meal_type_id = ds.slot_id;

# Task 3 : create feedback table

create table customer_feedback(
		feedback_id int,
        customer_id int not null,
        rating int not null check(rating between 1 and 5));
        
INSERT INTO customer_feedback (feedback_id, customer_id, rating) VALUES
(1,  1, 5),
(2,  1, 4),
(3,  2, 3),
(4,  3, 5),
(5,  5, 2),
(6,  6, 4),
(7, 11, 3),
(8, 12, 1);

# Query 1 : Left Join

select 
	c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.customer_id as feedback_cus_id,
    f.rating 
from customers as c
left join customer_feedback as f
on c.customer_id = f.customer_id
where feedback_id is Null;

# Query 2 : Right Join

select 
	c.customer_id,
    c.customer_name,
    f.feedback_id,
    f.customer_id as feedback_cus_id,
    f.rating 
from customers as c
right join customer_feedback as f
on c.customer_id = f.customer_id
where c.customer_id is Null;


