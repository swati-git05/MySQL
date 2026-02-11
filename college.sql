SHOW DATABASES;
USE COLLEGE ;

-- Create table name as player with column id, name, run , city, age 
create table player (
id int primary key,
name varchar(100),
run int not null,
city varchar(100),
age int not null
);
desc player;

INSERT INTO player (id, name, run, city, age) VALUES
(1, 'Virat', 12000, 'Delhi', 35),
(2, 'Rohit', 10500, 'Mumbai', 36),
(3, 'Rahul', 4500, 'Bangalore', 31),
(4, 'Shubman', 3200, 'Chandigarh', 24),
(5, 'Surya', 3800, 'Mumbai', 33),
(6, 'Hardik', 2800, 'Baroda', 30),
(7, 'Jadeja', 3000, 'Jamnagar', 35),
(8, 'Ishan', 2500, 'Patna', 26);
select* from player;


-- WA SQL query to find the player whose age is greater than 35
select*from player 
where age>35;

-- WA SQL query to find the player whose age is 25,30,32,27?
select* from player 
where age in (25,30,32,27);


-- . WA SQL Query to find the player whose run between 1000 to 10000
select* from player 
where run between 1000 and 10000;

-- WA SQL Query to count the player run wise
select run, count(*) as run_count from player 
group by run;

-- WA SQL Query: find the average run rage of players agewise
select age, avg(run)
from player
group by age;


-- WA SQL Query to find the same name players
select name , count(*)
from player
group by name 
having name >1;

-- . WA SQL Query to find the player whose is between 21 to 27 and avg run more than 1000
select age , avg(run)
from player
where  age between 21 and 27
group by age
having avg(run)>1000;

-- . WA SQL query to find the average run rate of a particular player by using its id
select id, avg(run)
from player
where id=3
group by id;

--  WA SQL query to give the 100 times more price value  if the player run is more than 5000

select id , name , run, city,age, (run*100) as price
from player 
where run>5000;













