use coaching_class_db;
select * from class_marks;

# Task 1
 
select 
	batch,
    count(*) as papers,
    round(avg(marks_out_of_100), 1) as avg_marks,
    max(marks_out_of_100) as best_mark
from class_marks
group by batch
order by best_mark desc;

# Task 2
select 
	subject,
    batch,
    count(*) as Papers,
    round(avg(marks_out_of_100),1) as avg_marks
from class_marks
group by subject, batch
having avg(marks_out_of_100) >=60
and count(*) >= 3
order by avg_marks desc;

# Task 3
select 
	count(*) as papers,
    batch,
   round(avg(attendance_pct),1) as avg_attendance
from class_marks
where exam_date >= '2026-09-01'
group by batch
having avg(attendance_pct) > 70
order by avg_attendance desc;

# Task 4
select 
	count(*) as papers,
    student_name,
    round(avg(marks_out_of_100),1) as avg_marks,
	max(marks_out_of_100) as best_makrs
from class_marks
group by student_name
having avg(marks_out_of_100) > 70
order by avg_marks desc
limit 5;

