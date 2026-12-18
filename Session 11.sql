--  Session 11 : Subqueries ( Scalar, Row, Table )

-- Task 1 

-- Database : two_wheeler_bd

create database two_wheeler_bd;
use two_wheeler_bd;

-- Table : listings
drop table if exists listings;

create table listings(listing_id int primary key,
					  brand varchar(30) not null,
                      model varchar(30) not null,
                      year int not null,
                      kms_driven int not null, 
                      price_inr int not null,
                      city varchar(30) not null);
			
insert into listings
values(1,  'Vortaza', 'Nimbus 125', 2019, 42000,  58000,  'Pune'),
(2,  'Vortaza', 'Nimbus 125', 2017, 61500,  31000,  'Bengaluru'),
(3,  'Brindlo', 'Charge 110', 2022, 14500,  72000,  'Jaipur'),
(4,  'Ketrax',  'Rover 150',  2020, 28300,  96000,  'Chennai'),
(5,  'Solvane', 'Pulse 200',  2023, 9800,   138000, 'Pune'),
(6,  'Ketrax',  'Rover 150',  2018, 47200,  54500,  'Lucknow'),
(7,  'Brindlo', 'Charge 110', 2016, 78400,  21000,  'Bengaluru'),
(8,  'Solvane', 'Glide 125',  2021, 22600,  67500,  'Jaipur'),
(9,  'Vortaza', 'Nimbus 150', 2024, 4300,   124000, 'Chennai'),
(10, 'Ketrax',  'Scout 110',  2019, 35700,  42500,  'Lucknow'),
(11, 'Brindlo', 'Charge 125', 2021, 19800,  73900,  'Pune'),
(12, 'Solvane', 'Glide 125',  2017, 66900,  29800,  'Chennai'),
(13, 'Vortaza', 'Nimbus 125', 2022, 12700,  81200,  'Jaipur'),
(14, 'Ketrax',  'Rover 150',  2024, 6100,   118500, 'Bengaluru'),
(15, 'Brindlo', 'Charge 110', 2018, 52300,  46000,  'Lucknow'),
(16, 'Solvane', 'Pulse 200',  2020, 31400,  92000,  'Bengaluru'),
(17, 'Vortaza', 'Nimbus 150', 2023, 15900,  105000, 'Lucknow'),
(18, 'Ketrax',  'Scout 110',  2016, 88200,  20500,  'Jaipur'),
(19, 'Brindlo', 'Charge 125', 2024, 3200,   127500, 'Chennai'),
(20, 'Solvane', 'Glide 125',  2019, 39800,  52000,  'Pune');

select * from listings;

-- Task 2 : two_wheeler_subqueries
-- Listings priced above the overall average, with each price's gap from that average

select
	*,
	price_inr - (select avg(price_inr) from listings) as gap_from_avg_inr
from listings
where price_inr > (select avg(price_inr) from listings)
order by price_inr desc;																																		

-- Task 3 : 
-- Listings sharing brand and year with the cheapest listing (includes that listing itself)

select * from listings
where (brand,year) = (select brand, year from listings order by price_inr limit 1)
order by listing_id;


-- Task 4 

-- Brands whose average price (rounded) is above the overall average price
SELECT
    brand_avg.brand,
    brand_avg.avg_price_inr
FROM (
    SELECT
        brand,
        ROUND(AVG(price_inr), 0) AS avg_price_inr
    FROM listings
    GROUP BY brand) AS brand_avg
WHERE brand_avg.avg_price_inr > (SELECT AVG(price_inr) FROM listings)
ORDER BY brand_avg.avg_price_inr DESC;
