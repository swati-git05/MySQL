show databases;
drop database emp;

use employee;
create table emp (
name varchar(100),
id int primary key,
age int not null,
salary int not null,
dept varchar(100)
);

insert into emp values('swati', 100, 21, 60000, 'HR'),
('Aarati', 101, 25, 50000, 'HR'),
('Manaswi', 102, 28, 20000, 'HR'),
('Pratiksha', 103, 29, 70000, 'HR');
select* from emp;
truncate table emp;
UPDATE EMP 
SET DEPT= CASE ID
WHEN 101 THEN 'IT'
WHEN 102 THEN 'HR'
WHEN 103 THEN 'SALE'
END;

SET SQL_SAFE_UPDATES=0;
SELECT* FROM EMP;
UPDATE EMP
SET DEPT='HR'
WHERE ID=100;

SELECT* FROM EMP;

-- WRITE A QUERY TO DISPLAY THE EMPLOYEE WHOSE NAME START WITH 'S' AND END WITH 'A'
SELECT* FROM EMP
WHERE NAME LIKE 'S%A';


-- FIND SECOND HIGHEST SALARY WITHOUT USING LIMIT 
SELECT  MAX(SALARY) 
FROM EMP  
WHERE SALARY < (SELECT MAX(Salary) from emp);

-- Display employees sorted by department (ASC) and salary (DESC).

SELECT* FROM EMP
ORDER BY DEPT ASC, SALARY DESC;

-- SALARY IS GREATER THAN AVERAGE SALARY

SELECT*FROM EMP 
WHERE SALARY>(SELECT AVG(SALARY) FROM EMP);

-- Find the maximum salary, then select employees with that salary

SELECT * FROM EMP
WHERE SALARY=(SELECT MAX(SALARY) FROM EMP);

