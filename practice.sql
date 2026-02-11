show databases;
create database practice;
use practice;
show databases;
create table city (
cityid int primary key,
name varchar(100) not null unique
);

insert into city values
( 1, 'pune'),
(2,'kolhapur'),
(3,'satara');
select* from city;
CREATE TABLE customer (
    cid INT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    contact VARCHAR(12) NOT NULL UNIQUE
    
);

INSERT INTO customer VALUES
(101, 'Swati', 'swati@gmail.com', '9876543210'),
(102, 'Amit', 'amit@gmail.com', '9123456780'),
(103, 'Riya', 'riya@gmail.com', '9988776655'),
(104, 'Neha', 'neha@gmail.com', '9001122334');


delete from customer 
where cid=104;

select* from customer;

create table ccjoin( 
cityid int ,
foreign key(cityid) references city(cityid),
cid int ,
foreign key(cid) references customer(cid)
);

select* from ccjoin;
insert into ccjoin values( 1, 101),
(2,102),
(3,103);
select* from ccjoin;

select name from city;

select*from city;
select* from customer;

where name='pune';

select * from customer
where length(name)>=2;

select c.name,cu.name
from city c 
inner join ccjoin cc on c.cityid=cc.cityid
inner join customer cu on cc.cid=cu.cid
where c.name='pune';

select cu.name, count(c.cityid)
from city c 
inner join ccjoin cc on c.cityid=cc.cityid
inner join customer cu on cc.cid=cu.cid
group by cu.name 
having count(c.cityid)=1;

select c.name, count(cu.cid)
from city c 
left join ccjoin cc on c.cityid=cc.cityid
left join customer cu on cc.cid=cu.cid
group by c.name 
having count(cu.cid)=0;

select cu.name, count(c.cityid)
from city c 
right join ccjoin cc on c.cityid=cc.cityid
right join customer cu on cc.cid=cu.cid
group by cu.name 
having count(c.cityid)=0;


















