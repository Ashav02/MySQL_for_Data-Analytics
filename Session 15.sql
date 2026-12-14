-- Task 1

-- Database : gym_membership_db

drop database if exists gym_membership_db;
create database gym_membership_db;
use gym_membership_db;	


-- Table : members

drop table if exists members;

-- Fictional gym members. A membership expires on joined_on + plan_months.

create table members(
	member_id int primary key,
    member_name varchar(30) not null,
	joined_on date not null,
    plan_months int not null check(plan_months in (1,3,6,12)),
    last_visit date);
    
insert into members(member_id,member_name,joined_on,plan_months,last_visit)
values(1,  'Kavya Nair',       '2025-06-01', 12, '2026-09-03'),
    (2,  'Rohan Mehta',      '2025-08-14',  6, '2026-09-18'),
    (3,  'Ishita Rao',       '2025-10-03',  3, '2026-10-05'),
    (4,  'Daniel Okafor',    '2026-06-15',  6, '2026-10-20'),
    (5,  'Priya Sundaram',   '2025-11-09', 12, '2026-11-01'),
    (6,  'Tomas Lindqvist',  '2026-01-22',  1, '2026-09-07'),
    (7,  'Meera Joshi',      '2026-06-05',  6, '2026-11-10'),
    (8,  'Carlos Ventura',   '2026-02-18',  3, '2026-09-25'),
    (9,  'Aisha Bello',      '2026-09-10',  3, '2026-11-02'),
    (10, 'Lucas Fernandes',  '2025-07-19', 12, '2026-10-12'),
    (11, 'Hana Kobayashi',   '2026-04-30',  6, '2026-09-29'),
    (12, 'Samuel Adeyemi',   '2025-12-20', 12, '2026-09-14'),
    (13, 'Nadia Haddad',     '2026-08-03',  1, '2026-09-21'),
    (14, 'Owen Brennan',     '2026-10-12', 12, '2026-11-15'),
    (15, 'Ananya Iyer',      '2025-09-27',  3, '2026-09-30');

select * from members;


-- Task 2 : 

-- Join date parts for each member, plus the time this query ran.
-- NOW() is evaluated once per statement, so checked_at and today_only are identical on every row.


select 	
	member_name,
    year(joined_on) as Join_Year,
    month(joined_on) as Join_Month,
    Day(joined_on) as Join_Day,
    now() as checked_at,
    date(now()) as today_only
from members
order by member_id;

-- Task 3 


select 
	member_name,
    date_add(joined_on, interval plan_months month) as expiry_date,
    date_sub(date_add(joined_on, interval plan_months month), interval 7 day) as reminder_date
from members
order by member_id;

-- Members whose membership expires within the 30 days after 2026-11-30.

SELECT
    member_name,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATEDIFF(DATE_ADD(joined_on, INTERVAL plan_months MONTH), '2026-11-30') AS days_left
FROM members
WHERE DATEDIFF(DATE_ADD(joined_on, INTERVAL plan_months MONTH), '2026-11-30') BETWEEN 1 AND 30
ORDER BY expiry_date;