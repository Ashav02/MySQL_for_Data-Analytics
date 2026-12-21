-- Session 12 : CTE ( Common Table Expression)

-- Task 1 

-- Database : two_wheeler_db 

use two_wheeler_bd;

select * from listings;

create table yearly_resales(
	sales_year int not null,
    brand varchar(30) not null,
    unit_sold int not null,
    primary key (sales_year, brand));
    
insert into yearly_resales(sales_year,brand, unit_sold)
values(2019, 'Vortaza', 120),
(2019, 'Brindlo',  85),
(2019, 'Solvane', 260),
(2020, 'Vortaza',  45),
(2020, 'Brindlo', 310),
(2020, 'Solvane', 150),
(2021, 'Vortaza', 210),
(2021, 'Brindlo',  90),
(2021, 'Solvane', 375),
(2022, 'Vortaza', 165),
(2022, 'Brindlo', 240),
(2022, 'Solvane',  58),
(2023, 'Vortaza', 330),
(2023, 'Brindlo', 175),
(2023, 'Solvane',  92),
(2024, 'Vortaza', 400),
(2024, 'Brindlo', 128),
(2024, 'Solvane', 287),
(2025, 'Vortaza',  73),
(2025, 'Brindlo', 214),
(2025, 'Solvane', 340);


select * from yearly_resales;

-- CTE 

-- Total units sold per year

with yearly_total as 
	(select sales_year,
    sum(unit_sold) as Total_units
    from yearly_resales
    group by sales_year)
select sales_year, Total_units from yearly_total
order by sales_year desc;


-- Task 2 

-- Year-over-year change in total units sold, comparing each year with the previous year

with yearly_total as 
	(select sales_year,
	sum(unit_sold) as Total_units_sales
    from yearly_resales
    group by sales_year)
select 
	cur.sales_year,
    cur.Total_units_sales as Units,
    pre.Total_units_sales as pre_Units,
    round(100* (cur.Total_units_sales - pre.Total_units_sales) / pre.Total_units_sales, 1) as yoy_growth_pct
from yearly_total as cur
join yearly_total as pre
on cur.sales_year = pre.sales_year + 1 
order by cur.sales_year;

-- Task 3 

-- Top brand by total units sold, and its share of all units sold
WITH brand_totals AS (
    SELECT
        brand,
        SUM(unit_sold) AS total_units
    FROM yearly_resales
    GROUP BY brand),
top_brand AS (
    SELECT
        brand,
        total_units
    FROM brand_totals
    ORDER BY total_units DESC
    LIMIT 1)
SELECT
    tb.brand AS top_brand,
    tb.total_units AS top_brand_units,
    ROUND(100.0 * tb.total_units / SUM(bt.total_units), 1) AS share_pct
FROM top_brand AS tb
CROSS JOIN brand_totals AS bt
GROUP BY tb.brand, tb.total_units; 
    
    
-- Depreciation schedule: a bike priced at 80,000 INR loses 12% of its value each year for 6 years
WITH RECURSIVE depreciation AS (
    SELECT
        0 AS age_years,
        CAST(80000 AS DECIMAL(10,2)) AS value_inr
    UNION ALL
    SELECT
        age_years + 1,
        CAST(ROUND(value_inr * 0.88, 2) AS DECIMAL(10,2))
    FROM depreciation
    WHERE age_years < 6
)
SELECT
    age_years,
    value_inr
FROM depreciation
ORDER BY age_years;