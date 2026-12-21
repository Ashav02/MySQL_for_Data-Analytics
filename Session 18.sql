-- Session 18 

-- Task 1

-- Database : society_energy_db

create database society_energy_db;
use society_energy_db;

-- Fictional housing society: electricity meter readings, July to September 2026.
-- Table : meter_reading

create table meter_reading(
	reading_id int primary key not null,
    flat_No int not null,
    wing varchar (30) not null,
    reading_date date,
    units_kwh int not null,
    rate_per_units decimal(4,2) not null);

insert into meter_reading values
(1,  '101', 'A', '2026-07-31', 212, 5.50),
(2,  '102', 'A', '2026-07-31', 148, 6.10),
(3,  '103', 'A', '2026-07-31',  96, 5.75),
(4,  '104', 'A', '2026-07-31', 335, 6.80),
(5,  '101', 'B', '2026-07-31', 178, 5.90),
(6,  '102', 'B', '2026-07-31', 264, 6.25),
(7,  '103', 'B', '2026-07-31', 121, 5.60),
(8,  '104', 'B', '2026-07-31', 402, 7.10),
(9,  '101', 'C', '2026-07-31', 157, 6.00),
(10, '102', 'C', '2026-07-31', 289, 6.45),
(11, '103', 'C', '2026-07-31',  90, 5.50),
(12, '104', 'C', '2026-07-31', 371, 6.90),
(13, '101', 'A', '2026-08-31', 230, 5.80),
(14, '102', 'A', '2026-08-31', 167, 6.20),
(15, '103', 'A', '2026-08-31', 104, 5.65),
(16, '104', 'A', '2026-08-31', 388, 7.00),
(17, '101', 'B', '2026-08-31', 195, 6.05),
(18, '102', 'B', '2026-08-31', 276, 6.35),
(19, '103', 'B', '2026-08-31', 132, 5.90),
(20, '104', 'B', '2026-08-31', 419, 7.25),
(21, '101', 'C', '2026-08-31', 170, 6.15),
(22, '102', 'C', '2026-08-31', 301, 6.60),
(23, '103', 'C', '2026-08-31', 115, 5.75),
(24, '104', 'C', '2026-08-31', 450, 7.50),
(25, '101', 'A', '2026-09-30', 201, 6.00),
(26, '102', 'A', '2026-09-30', 139, 6.30),
(27, '103', 'A', '2026-09-30',  98, 5.70),
(28, '104', 'A', '2026-09-30', 312, 6.95),
(29, '101', 'B', '2026-09-30', 186, 6.10),
(30, '102', 'B', '2026-09-30', 249, 6.40),
(31, '103', 'B', '2026-09-30', 127, 5.85),
(32, '104', 'B', '2026-09-30', 365, 7.05),
(33, '101', 'C', '2026-09-30', 161, 6.20),
(34, '102', 'C', '2026-09-30', 284, 6.55),
(35, '103', 'C', '2026-09-30', 107, 5.50),
(36, '104', 'C', '2026-09-30', 330, 6.75);

select * from meter_reading;

-- Task 2

-- Monthly bill per flat: units multiplied by rate, rounded to 2 decimals.
CREATE OR REPLACE VIEW v_monthly_flat_bill AS
SELECT
    flat_No,
    wing,
    MONTH(reading_date) AS bill_month,
    units_kwh,
    ROUND(units_kwh * rate_per_units, 2) AS bill_amount_inr
FROM meter_reading;

-- Task 3 

-- Wing A only. Plain SELECT with a WHERE filter (no joins, GROUP BY or aggregates),
-- so it is updatable and changes pass through to meter_readings.
CREATE OR REPLACE VIEW v_wing_a_readings AS
SELECT reading_id, flat_No, wing, reading_date, units_kwh, rate_per_units
FROM meter_reading
WHERE wing = 'A';

-- Correction through the view: flat 102 (wing A), August 2026, units 167 -> 176.
UPDATE v_wing_a_readings
SET units_kwh = 176
WHERE flat_No = '102' AND reading_date = '2026-08-31';	

-- Dashboard: one row per wing. GROUP BY and aggregates make it read-only.
CREATE OR REPLACE VIEW v_wing_summary AS
SELECT
    wing,
    SUM(units_kwh) AS total_units,
    ROUND(AVG(units_kwh * rate_per_unit), 2) AS average_bill_inr
FROM meter_reading
GROUP BY wing;

-- Fails with MySQL error 1288 (HY000): the target table v_wing_summary of the UPDATE is not updatable.
-- UPDATE v_wing_summary SET total_units = 0 WHERE wing = 'A';