-- Task 1 : Create database and tables 

-- Database : fest registration database
-- ===============================================================

create database fest_registration_db;
use fest_registration_db;

drop table if exists online_registrations;
drop table if exists counter_registrations;

-- Table :online registrations
-- ===============================================================

create table online_registrations(
	reg_id int unique not null,
    student_name varchar(30) not null,
    college varchar(30) not null,
    event_name varchar(30) not null,
    fee_inr int not null check(fee_inr between 100 and 500),
    red_date date);

-- Table : counter registrations 
-- ===============================================================
    
create table counter_registrations(
	reg_id int unique not null,
    student_name varchar(30) not null,
    college varchar(30) not null,
    event_name varchar(30) not null,
    fee_inr int not null check(fee_inr between 100 and 500),
    red_date date);

--  Data : online_registrations (12 Rows)
-- First 4 rows are the students who also registered at the counter
-- ===============================================================

INSERT INTO online_registrations
VALUES
(1001, 'Aarav Mehta',     'Sunrise Arts College',            'Battle of Bands',     500, '2026-10-05'),
(1002, 'Diya Patel',      'Lotus Science Institute',         'Classical Dance',     200, '2026-10-07'),
(1003, 'Rohan Iyer',      'Maple Leaf Engineering College',  'Hackathon',           400, '2026-10-09'),
(1004, 'Meera Nair',      'Riverside Commerce College',      'Photography Contest', 250, '2026-10-12'),
(1005, 'Kabir Singh',     'Horizon Law College',             'Debate Championship', 180, '2026-10-14'),
(1006, 'Ananya Reddy',    'Sunrise Arts College',            'Street Play',         150, '2026-10-16'),
(1007, 'Ishaan Gupta',    'Evergreen College of Education',  'Quiz Mania',          120, '2026-10-19'),
(1008, 'Sneha Kulkarni',  'Lotus Science Institute',         'Solo Singing',        100, '2026-10-21'),
(1009, 'Vikram Joshi',    'Maple Leaf Engineering College',  'Short Film Making',   350, '2026-10-23'),
(1010, 'Tanvi Desai',     'Riverside Commerce College',      'Stand-up Comedy',     300, '2026-10-25'),
(1011, 'Arjun Verma',     'Horizon Law College',             'Treasure Hunt',       130, '2026-10-27'),
(1012, 'Priya Shah',      'Evergreen College of Education',  'Fashion Show',        450, '2026-10-28');

--  Data : counter_registrations (12 Rows)
-- First 4 rows match the online students above
-- ===============================================================
INSERT INTO counter_registrations
VALUES
(2001, 'Aarav Mehta',     'Sunrise Arts College',            'Battle of Bands',     500, '2026-11-02'),
(2002, 'Diya Patel',      'Lotus Science Institute',         'Classical Dance',     200, '2026-11-02'),
(2003, 'Rohan Iyer',      'Maple Leaf Engineering College',  'Hackathon',           400, '2026-11-03'),
(2004, 'Meera Nair',      'Riverside Commerce College',      'Photography Contest', 250, '2026-11-04'),
(2005, 'Nisha Bhatt',     'Sunrise Arts College',            'Solo Singing',        100, '2026-11-04'),
(2006, 'Karan Malhotra',  'Maple Leaf Engineering College',  'Debate Championship', 180, '2026-11-05'),
(2007, 'Pooja Chauhan',   'Horizon Law College',             'Quiz Mania',          120, '2026-11-06'),
(2008, 'Yash Trivedi',    'Evergreen College of Education',  'Street Play',         150, '2026-11-06'),
(2009, 'Riya Sharma',     'Lotus Science Institute',         'Fashion Show',        450, '2026-11-07'),
(2010, 'Dev Pandya',      'Riverside Commerce College',      'Treasure Hunt',       130, '2026-11-08'),
(2011, 'Simran Kaur',     'Sunrise Arts College',            'Stand-up Comedy',     300, '2026-11-09'),
(2012, 'Harsh Vora',      'Horizon Law College',             'Short Film Making',   350, '2026-11-10');

-- ===============================================================

-- Task 2 : Use Union all 
-- -----------------------------------------------------
-- Combined list of all registrations (Online + Counter)
-- Expected: 24 rows, sorted by reg_date
-- UNION ALL keeps every row, including the 4 students who registered twice
-- ORDER BY goes only after the last SELECT and applies to the whole result
-- -----------------------------------------------------

select *, 'online' as Source from online_registrations 
union all
select *, 'counter' as Source from counter_registrations 
order by red_date, reg_id;

-- ===============================================================

-- Task 3 : Union

-- -----------------------------------------------------
-- Unique registrations (UNION removes duplicate rows)
-- Only student_name, college and event_name are selected, so the 4 students
-- who registered both online and at the counter appear once.
-- Expected: 20 rows
-- (The matching UNION ALL query on the same 3 columns returns 24 rows;
--  24 - 4 duplicate registrations = 20.)
-- -----------------------------------------------------

select 
	student_name,
    college,
    event_name
from online_registrations
    union
Select
	student_name,
    college,
    event_name
from counter_registrations
order by student_name;

-- =====================================================

-- Task 4 : Table : workshop_registrations	
-- data as the other tables, but the columns are deliberately
-- declared in a DIFFERENT order (reg_date first, reg_id last).

drop table if exists workshop_registrations;

create table workshop_registrations(
	reg_id int,
	student_name varchar(30) not null,
	event_name varchar (30) not null,
    college varchar(30) not null,
    fee_inr int not null check( fee_inr between 100 and 500),
    reg_date date not null,
    primary key (reg_id));

insert into workshop_registrations
value(3001, 'Mihika Rao',      'Digital Illustration Workshop', 'Sunrise Arts College',           300, '2026-10-30'),
	 (3002, 'Aditya Banerjee', 'Creative Writing Workshop',     'Evergreen College of Education', 200, '2026-11-01'),
	 (3003, 'Naina Kapoor',    'Public Speaking Workshop',      'Horizon Law College',            100, '2026-11-03'),
	 (3004, 'Jay Solanki',     'Podcasting Workshop',           'Lotus Science Institute',        150, '2026-11-05'),
	 (3005, 'Kavya Menon',     'Stage Lighting Workshop',       'Maple Leaf Engineering College', 350, '2026-11-07'),
	 (3006, 'Rahul Bhatia',    'Mobile Photography Workshop',   'Riverside Commerce College',     250, '2026-11-09');
     
-- Union all tables 
-- All three tables combined with UNION ALL
-- UNION ALL matches columns by POSITION, not by name, so every SELECT lists
-- the columns in the same order, and workshop_registrations is NOT queried
-- with SELECT * (its physical column order is different).
-- Expected: 30 rows (12 Online + 12 Counter + 6 Workshop)

select *,'Online' as Source
from online_registrations
union all 
select *, 'Counter' as Source
from counter_registrations
union all
select *, 'Workshop' as Source
from workshop_registrations
order by red_date, reg_id;
		
