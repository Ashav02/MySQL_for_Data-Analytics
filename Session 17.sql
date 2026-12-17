-- Session 17

-- Task 1 : gym_case.sql

-- Gym activity per member: visits in the last 30 days and monthly fee.
-- member_id values match the 15 members created in gym_dates.sql.

-- Datebase : gym_membership_db
use gym_membership_db;

-- Table : gym_activity

create table gym_activity(
	member_id int not null,
    visit_last_30_days int not null,
    monthly_fee_inr int not null);
    
insert gym_activity(member_id,visit_last_30_days,monthly_fee_inr)
values  (1,  22, 1800),(2,   2, 1200),(3,  17, 2500),
		(4,   9, 1500),(5,  28, 2200),
		(6,   0,  800),(7,  14, 1000),
		(8,   3, 1200),(9,  16, 1600),
		(10, 11, 2000),(11, 25, 1400),
		(12,  6,  900),(13,  1, 1000),
		(14, 19, 2400),(15, 12, 1700);
    
select * from gym_activity;

-- Task : 2
-- using CASE WHEN 
-- Engagement level by visits in the last 30 days.
-- Highest threshold is tested first, so 16+ is Regular before the 8+ check applies.

select 
	member_id,
	case
		when visit_last_30_days >= 16 then "Reguler"
        when visit_last_30_days between 8 and 15  then "Occasional"
        when visit_last_30_days < 8 then "Dormant"
	end as engagement
from gym_activity
order by member_id;

-- Task 3
-- -- Members and total monthly fees per fee bin.

select 
	case 
		when monthly_fee_inr < 1200 then "Basic"
        when monthly_fee_inr between 1200 and 1799 then "Standard"
        else "Premium"
	end as fee_bin,
    count(*) as member_count,
    sum(monthly_fee_inr) as total_fee_inr
from gym_activity
group by fee_bin
order by min(monthly_fee_inr);																				
        
        
-- Task 4
-- Risk label per member, joined to their visits, lowest visits first.
SELECT
    m.member_name,
    CASE
        WHEN a.visit_last_30_days < 4 THEN 'Churn Risk'
        WHEN a.visit_last_30_days < 8 THEN 'Watch'
        ELSE 'Healthy'
    END AS risk_label
FROM members AS m
JOIN gym_activity AS a ON a.member_id = m.member_id
ORDER BY a.visit_last_30_days ASC;
