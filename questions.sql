show databases;
use college;
show tables;
select* from player;
select* from course;
select* from student2;
select * from placement;
select* from csjoin;


-- Write SQL Query to show the course list who having more than 3 students?

select c. course_name, count(s.sid) as student_count
from course c
inner join csjoin cs on c.courseid=cs.courseid
inner join student2 s on cs.sid=s.sid
group by c.course_name
 having count(s.sid)>3;

-- Write SQL Query to show the student name with highest package
 select s.name , p.package 
 from student2 s
 inner join csjoin cs on s.sid=cs.sid
 inner join placement p on cs.pid= p.pid
 where p.package=(select max(package) from placement);
 

