drop database if exists gym_membership_db;

# Task 1 : create database and create table

create database gym_membership_db;

use gym_membership_db;

create table member_contacts(
	member_id int,
    full_name varchar (20) not null,
    member_code varchar (20) not null);
    
insert into member_contacts
values(1,  ' rEKHA patel ',         ' gym-ahd-0007'),
(2,  'ARJUN   mehta',         'GYM_AHD_0012 '),
(3,  '  kavya Sharma',        'Gym-Ahd-0015'),
(4,  'rohan DESAI  ',         '  gym_ahd_0021'),
(5,  ' Meera  nair ',         'GYM-AHD-0023  '),
(6,  'dhruv JOSHI',           ' Gym_Ahd_0030 '),
(7,  '  ANANYA   iyer  ',     'gym-sur-0004'),
(8,  'Vikram  chauhan',       ' GYM_SUR_0009'),
(9,  'sneha   RAO ',          'gym-sur-0011  '),
(10, ' Karan  VERMA',         'Gym_Vad_0002 '),
(11, 'tanvi  bhatt  ',        '  GYM-VAD-0006'),
(12, '  ISHAAN kapoor ',      'gym_vad_0013');


select * from member_contacts;

select member_id,
	  concat('[', full_name, ']') as raw_name,
	  concat('[', member_code, ']') as raw_code
from member_contacts;
