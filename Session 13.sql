-- Session 13 : Window Functions | OVER, PARTITION BY

-- Task 1 
-- Database : upi_payment_db

create database upi_payment_db;
use upi_payment_db;

-- table : Payments
drop table if exists payments;

create table payments(
	payment_id integer,
    sender_handle varchar (30) not null,
    merchant_category varchar (30) not null,
    amount_inr numeric(10,2) not null check (amount_inr > 0),
    paid_on DATE not null,
    primary key (payment_id));
    
insert into payments
values(1001, 'asha@fictbank',      'Groceries',  1250.00, '2026-10-02'),
(1002, 'ravi@demopay',       'Dining',      380.00, '2026-10-03'),
(1003, 'meera@samplewallet', 'Transport',    95.00, '2026-10-03'),
(1004, 'kabir@testupi',      'Utilities',  2140.00, '2026-10-05'),
(1005, 'nisha@fictbank',     'Groceries',   620.00, '2026-10-06'),
(1006, 'arjun@demopay',      'Transport',    20.00, '2026-10-07'),
(1007, 'asha@fictbank',      'Dining',      845.50, '2026-10-08'),
(1008, 'ravi@demopay',       'Groceries',  3310.00, '2026-10-09'),
(1009, 'meera@samplewallet', 'Utilities',  1575.00, '2026-10-10'),
(1010, 'kabir@testupi',      'Dining',     4000.00, '2026-10-11'),
(1011, 'nisha@fictbank',     'Transport',   260.00, '2026-10-12'),
(1012, 'arjun@demopay',      'Utilities',   499.00, '2026-10-13'),
(1013, 'asha@fictbank',      'Transport',   140.00, '2026-10-14'),
(1014, 'ravi@demopay',       'Groceries',  1250.00, '2026-10-15'), -- same amount and category as 1001
(1015, 'meera@samplewallet', 'Dining',      730.00, '2026-10-16'),
(1016, 'kabir@testupi',      'Transport',  1190.00, '2026-10-17'),
(1017, 'nisha@fictbank',     'Utilities',  3050.00, '2026-10-18'),
(1018, 'arjun@demopay',      'Groceries',   185.00, '2026-10-19'),
(1019, 'asha@fictbank',      'Utilities',   910.00, '2026-10-20'),
(1020, 'ravi@demopay',       'Transport',    55.00, '2026-10-21'),
(1021, 'meera@samplewallet', 'Groceries',  2475.00, '2026-10-23'),
(1022, 'kabir@testupi',      'Utilities',   330.00, '2026-10-25'),
(1023, 'nisha@fictbank',     'Dining',     1080.00, '2026-10-28'),
(1024, 'arjun@demopay',      'Dining',      615.00, '2026-10-31');

select * from payments;

-- Task 2 

-- Every payment with the overall average amount and each payment's difference from it.
-- Window functions keep all rows (unlike GROUP BY, which would collapse them).
-- Assumes a table named `payments` with an `amount_inr` column.

select 
	*,
    round(avg(amount_inr) over(),2) as overall_avg,
    round(amount_inr - avg(amount_inr) over(),2) as diff_from_avg
from payments;

-- Task 3

select 
	payment_id,
    merchant_category,
    amount_inr,
    avg(amount_inr) over(partition by merchant_category) as category_avg,
    sum(amount_inr) over(partition by merchant_category) as category_total,
    round(amount_inr * 100.00 / nullif(sum(amount_inr) over(partition by merchant_category),0),2) as pct_of_category_total
from payments
order by merchant_category, payment_id;


-- Task 4

select 
	sender_handle,
    paid_on,
    amount_inr,
    sum(amount_inr) over(partition by sender_handle order by paid_on, payment_id) as running_total_inr
from payments
order by sender_handle, paid_on, payment_id;


WITH running AS (
    SELECT
        sender_handle,
        paid_on,
        payment_id,
        SUM(amount_inr) OVER (PARTITION BY sender_handle ORDER BY paid_on, payment_id) AS running_total_inr,
        SUM(amount_inr) OVER (PARTITION BY sender_handle) AS total_spend,
        ROW_NUMBER() OVER (PARTITION BY sender_handle ORDER BY paid_on DESC, payment_id DESC) AS rn_from_last
    FROM payments
)
SELECT
    sender_handle,
    running_total_inr AS last_running_total,
    total_spend,
    CASE WHEN ROUND(running_total_inr, 2) = ROUND(total_spend, 2)
         THEN 'match' ELSE 'MISMATCH' END AS check_result
FROM running
WHERE rn_from_last = 1
ORDER BY sender_handle;
	
