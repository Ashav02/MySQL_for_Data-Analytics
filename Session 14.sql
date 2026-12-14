-- Session 14

-- Database : upi_payment_db

use upi_payment_db;

-- Task 1 

-- Table : Pyaments
select * from payments;


-- Qurey : upi_ranking.sql

select 
	sender_handle,
    payment_id,
    paid_on,
    amount_inr,
    row_number() over(partition by sender_handle order by paid_on desc, payment_id desc) as payment_no
from payments
order by sender_handle, payment_id;

-- Task 2 

-- USING RANK()

select
	payment_id, 
    merchant_category,
    amount_inr,
    rank() over(partition by merchant_category order by amount_inr desc) as rank_num,
    dense_rank() over(partition by merchant_category order by amount_inr desc) as denserank
from payments
order by merchant_category, amount_inr desc, payment_id;

-- Task 3 : Use CTE and row_number()
-- Latest payment per sender_handle using CTE + ROW_NUMBER

with ranked_payments as (
select 
	sender_handle,
    amount_inr,
    paid_on,
    row_number() over(partition by sender_handle order by paid_on desc) as rn
from payments)
select
	sender_handle,
    amount_inr,
    paid_on,
    rn
from ranked_payments
where rn = 1;

-- Task 4 : 
-- Top 2 largest amount_inr per merchant_category (DENSE_RANK keeps ties)

with dense_ranking as (
select
	merchant_category,
    sender_handle,
    paid_on,
    amount_inr,
    dense_rank() over(partition by merchant_category order by amount_inr desc) as dr
from payments) 
select 
	merchant_category,
    sender_handle,
    paid_on,
    amount_inr,
    dr
from dense_ranking
where dr <= 2
order by amount_inr desc;