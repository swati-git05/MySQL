show databases;
use college;

-- create table of name student with columns
create table student(
id int primary key,
name varchar(100),
email varchar(100) unique,
contact int not null,
tenper float not null,
twlper float not null,
degree float not null
);

-- store the result of 10 students in table 

insert into student values
(1, "swati", "swati@gmail.com", "935976", 91.40, 75.40, 8.7),
(2, "suhas", "suhas@gmail.com", "924776", 48.89, 89.90, 3.9),
(3, "sagar", "sagar@gmail.com", "438246", 69.93, 58.40, 9.9),
(4, "soham", "soham@gmail.com", "284676", 69.70, 75.80, 6.8),
(5, "aarati", "aarati@gmail.com", "857626", 89.40, 90.40, 7.4),
(6, "manaswi", "manaswi@gmail.com", "939267", 91.65, 85.40, 8.9),
(7, "pratiksha", "pratiksha@gmail.com", "397625", 80.40, 67.40, 5.7),
(8, "shrawani", "shrawani@gmail.com", "725876", 71.40, 78.40, 3.6),
(9, "rutuja", "rutuja@gmail.com", "904217", 91.40, 75.40, 8.9),
(10, "komal", "komal@gmail.com", "025984", 50.40, 38.40, 7.7);

-- Fetch all students' data from the table
select* from student;

-- fetch id,name and contact of student
select id, name,contact 
from student;

-- fetch student details whose name is soham and komal
select*from student 
where name in ("komal", "soham");

select* from student 
where name="komal"or name= "soham";

-- fetch student details whose temper is greater than 60 and twlper is less tahn 90 
select* from student 
where tenper>60 and twlper<90;

-- Fetch student whose through out marks is more than 60%
select* from student 
where tenper>60 and twlper>60;

update student
set degree= case id
when 1 then 60
when 2 then 80
when 3 then 29
when 4 then 30
when 5 then 87
when 6 then 95
when 7 then 76
when 8 then 82
when 9 then 80
when 10 then 65
end;
SET SQL_SAFE_UPDATES=0;
select*from student;

--  Fetch student whose name is suhas and ten,twl and degree percentage is more than 70
select*from student 
where name= "aarati" and tenper>70 and twlper>70 and degree>70;

-- . Fetch student whose twlper is less than 40 and degree percentage is greater than 70
select*from student 
where twlper<40 and degree>70;

-- delete student whose name is swati and id is 1 
delete from student
where name="swati" and id=1;
select * from  student;

-- update the student contact and email by using its id and name
update student 
set contact=909042,
email= "bhaw@gmail.com "
where id=2 and 
name ="suhas";
select*from student;

 -- add the address, gender column in the student table?
alter table student
add column address varchar(100), 
add column gender varchar(100);
select* from student;

-- rename column id to student_id
alter table student 
change id  student_id int not null;
select * from student;

alter table student
rename column name to student_name;

-- 
