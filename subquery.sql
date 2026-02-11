show databases;
use employee;

CREATE TABLE empl (
    empno    INT,
    ename    VARCHAR(20),
    job      VARCHAR(20),
    mgr      INT,
    hiredate DATE,
    sal      DECIMAL(7,2),
    comm     DECIMAL(7,2),
    deptno   INT
);

INSERT INTO empl VALUES
(1, 'Amit',  'CLERK',     3, '2020-01-10', 1200, NULL, 10),
(2, 'Riya',  'MANAGER',   NULL, '2019-03-15', 3000, NULL, 20),
(3, 'Karan', 'SALESMAN',  2, '2021-07-20', 1500, 200, 30),
(4, 'Neha',  'CLERK',     2, '2022-05-05',  900, NULL, 10),
(5, 'Vijay', 'ANALYST',   2, '2018-11-11', 2800, NULL, 20);



SELECT* FROM EMPL;

SELECT ename, SAL*12 AS ANNUL_SAL FROM empl;
select ename , job , sal/2 as halt_termsal from empl;













