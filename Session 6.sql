use coaching_class_db;

# Task 1 
# Query 1 : coaching aggregation

select 
	count(subject) as Total_papers,
    sum(marks_out_of_100) as Total_Marks,
    avg(marks_out_of_100) as Avg_makrs,
    min(marks_out_of_100) as Lowest_marks,
    max(marks_out_of_100) as Highest_marks
from class_marks;

# Task 2 
# Query 1 
select 
	round(avg(attendance_pct),1) as Avg_attendance_pct,
    min(attendance_pct) as Lowest_attendance_pct,
    max(attendance_pct) as Highest_attendance_pct
from class_marks
where batch = "Evening";

# Query 2 : 

select 
	count(*) as paper_below_35
from class_marks
where marks_out_of_100 < 35;

# Task 3 
select
    round(100.0 * sum(case when marks_out_of_100 >= 75 then 1 else 0 end) / count(*), 2) as distinction_pct
from class_marks;

	

