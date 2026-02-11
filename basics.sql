show databases;
USE PRACTICE;
CREATE TABLE DTASK (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    pin INT NOT NULL
);

INSERT INTO DTASK (id, name, city, pin) VALUES
(10001, 'Swati', 'Pune', 411001),
(10002, 'Amit', 'Mumbai', 400001),
(10003, 'Riya', 'Delhi', 110001),
(10004, 'Rahul', 'Bengaluru', 560001),
(10005, 'Neha', 'Chennai', 600001);


select* from DTASK;

-- Display only the D_NAME column.
SELECT NAME FROM DTASK;
SELECT NAME , PIN FROM DTASK;
SELECT * FROM DTASK WHERE ID=10001;
SELECT * FROM DTASK;
SELECT* FROM DTASK WHERE ID>2;
SELECT*FROM DTASK WHERE NAME LIKE '%I' ;
SELECT * FROM DTASK ORDER BY ID DESC;

SELECT COUNT(*) FROM DTASK;
SELECT COUNT(CITY) FROM DTASK
WHERE CITY='Mumbai';

select database();
select * from dtask
WHERE CITY='DELHI' AND PIN=110001;

SELECT* FROM DTASK
WHERE CITY IN('DELHI','MUMBAI');

SELECT* FROM DTASK
WHERE PIN<>110001;
SELECT* FROM DTASK
WHERE  ID BETWEEN 2 AND 5;
SELECT upper(NAME),lower(city) FROM DTASK;

select * from dtask
where length(name)>4;
select substring('mumbai', 1,3);
select concat('swati',' ', 'disale');


