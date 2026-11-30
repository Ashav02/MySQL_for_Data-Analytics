

drop database if exists coaching_class_db;

create database coaching_class_db;

use coaching_class_db;

# Task 1 : Creat table and insert a data

drop table if exists class_marks;
create table class_marks(
	mark_id int,
    student_name varchar (50),
    batch varchar (20),
    subject varchar (20),
    marks_out_of_100 int,
    attendance_pct INT,
    exam_date date,
    primary key (mark_id));
    

insert into class_marks(mark_id, student_name, batch, subject, marks_out_of_100, attendance_pct, exam_date)
value(1,  'Ashav',  'Morning', 'Maths',   88, 92, '2026-08-12'),
     (2,  'Ashav',  'Morning', 'Science', 92, 94, '2026-09-16'),
     (3,  'Ashav',  'Morning', 'English', 85, 93, '2026-10-14'),
     (4,  'Ananya', 'Morning', 'Maths',   95, 98, '2026-08-12'),
     (5,  'Ananya', 'Morning', 'Science', 98, 97, '2026-09-16'),
     (6,  'Ananya', 'Morning', 'English', 90, 98, '2026-10-14'),
     (7,  'Meera',  'Morning', 'Maths',   64, 78, '2026-08-12'),
     (8,  'Meera',  'Morning', 'Science', 58, 80, '2026-09-16'),
     (9,  'Meera',  'Morning', 'English', 70, 75, '2026-10-14'),
     (10, 'Karan',  'Morning', 'Maths',   45, 62, '2026-08-12'),
     (11, 'Karan',  'Morning', 'Science', 52, 58, '2026-09-16'),
     (12, 'Karan',  'Morning', 'English', 38, 60, '2026-10-14'),
     (13, 'Aditi',  'Evening', 'Maths',   76, 85, '2026-08-13'),
     (14, 'Aditi',  'Evening', 'Science', 72, 83, '2026-09-17'),
     (15, 'Aditi',  'Evening', 'English', 80, 88, '2026-10-15'),
     (16, 'Ishaan', 'Evening', 'Maths',   68, 81, '2026-08-13'),
     (17, 'Ishaan', 'Evening', 'Science', 74, 79, '2026-09-17'),
     (18, 'Ishaan', 'Evening', 'English', 66, 84, '2026-10-15'),
     (19, 'Neha',   'Evening', 'Maths',   82, 90, '2026-08-13'),
     (20, 'Neha',   'Evening', 'Science', 79, 91, '2026-09-17'),
     (21, 'Neha',   'Evening', 'English', 91, 89, '2026-10-15'),
     (22, 'Rohan',  'Weekend', 'Maths',   35, 55, '2026-08-15'),
     (23, 'Rohan',  'Weekend', 'Science', 28, 57, '2026-09-19'),
     (24, 'Rohan',  'Weekend', 'English', 42, 60, '2026-10-17'),
     (25, 'Sneha',  'Weekend', 'Maths',   61, 70, '2026-08-15'),
     (26, 'Sneha',  'Weekend', 'Science', 66, 72, '2026-09-19'),
     (27, 'Sneha',  'Weekend', 'English', 58, 68, '2026-10-17'),
     (28, 'Vikram', 'Weekend', 'Maths',   55, 66, '2026-08-15'),
     (29, 'Vikram', 'Weekend', 'Science', 49, 64, '2026-09-19'),
     (30, 'Vikram', 'Weekend', 'English', 60, 69, '2026-10-17');
     
     
select * from class_marks;
     
# Task 2

# First Query : Find a name latter are 'A' and 'sh' in name

select 
	student_name,
    subject,
    marks_out_of_100
from class_marks
where student_name like 'A%'
or student_name like 'sh%';

# Second Query : Find a five latter using '_' in the query

select 
	student_name,
    subject,
    marks_out_of_100
from class_marks
where student_name like '_____';

# Task 3

# First Query : Find marks between 60 to 80 using WHERE and aggrigations. 

select 
	mark_id,
    student_name,
    marks_out_of_100,
    exam_date
from class_marks
where marks_out_of_100 between 60 and 80
and exam_date between '2026-09-01' and '2026-09-30';

# Task 4 

select
	*
from class_marks
where subject in ('Maths','Science') 
and batch in ('Morning','Weekend')
and marks_out_of_100 >= 75;
 
