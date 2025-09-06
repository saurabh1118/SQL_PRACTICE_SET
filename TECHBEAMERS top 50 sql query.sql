select * from techbeamers.dbo.Worker;
select * from techbeamers.dbo.Title;
select * from techbeamers.dbo.Bonus;

/*

Sample Table – Worker

CREATE TABLE Worker (
    WORKER_ID INT NOT NULL PRIMARY KEY,
    FIRST_NAME CHAR(25),
    LAST_NAME CHAR(25),
    SALARY INT,
    JOINING_DATE DATETIME,
    DEPARTMENT CHAR(25)
);

INSERT INTO Worker (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
    (1, 'Monika', 'Arora', 100000, '2021-02-20 09:00:00', 'HR'),
    (2, 'Niharika', 'Verma', 80000, '2021-06-11 09:00:00', 'Admin'),
    (3, 'Vishal', 'Singhal', 300000, '2021-02-20 09:00:00', 'HR'),
    (4, 'Amitabh', 'Singh', 500000, '2021-02-20 09:00:00', 'Admin'),
    (5, 'Vivek', 'Bhati', 500000, '2021-06-11 09:00:00', 'Admin'),
    (6, 'Vipul', 'Diwan', 200000, '2021-06-11 09:00:00', 'Account'),
    (7, 'Satish', 'Kumar', 75000, '2021-01-20 09:00:00', 'Account'),
    (8, 'Geetika', 'Chauhan', 90000, '2021-04-11 09:00:00', 'Admin');

	BONUS TABLE

CREATE TABLE Bonus (
    WORKER_REF_ID INT,
    BONUS_AMOUNT INT,
    BONUS_DATE DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Bonus (WORKER_REF_ID, BONUS_AMOUNT, BONUS_DATE) VALUES
    (1, 5000, '2023-02-20'),
    (2, 3000, '2023-06-11'),
    (3, 4000, '2023-02-20'),
    (1, 4500, '2023-02-20'),
    (2, 3500, '2023-06-11');

	TITLE TABLE

CREATE TABLE Title (
    WORKER_REF_ID INT,
    WORKER_TITLE CHAR(25),
    AFFECTED_FROM DATETIME,
    FOREIGN KEY (WORKER_REF_ID) REFERENCES Worker(WORKER_ID) ON DELETE CASCADE
);

INSERT INTO Title (WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM) VALUES
    (1, 'Manager', '2023-02-20 00:00:00'),
    (2, 'Executive', '2023-06-11 00:00:00'),
    (8, 'Executive', '2023-06-11 00:00:00'),
    (5, 'Manager', '2023-06-11 00:00:00'),
    (4, 'Asst. Manager', '2023-06-11 00:00:00'),
    (7, 'Executive', '2023-06-11 00:00:00'),
    (6, 'Lead', '2023-06-11 00:00:00'),
    (3, 'Lead', '2023-06-11 00:00:00');
*/

   

--1. Write SQL Query to Display FIRST_NAME with Alias WORKER_NAME.
SELECT First_Name AS WORKER_NAME FROM techbeamers.dbo.Worker;

--2. Write SQL Query to Display FIRST_NAME in Upper Case from the Worker Table.
SELECT UPPER(FIRST_NAME) AS WORKER_NAME FROM techbeamers.dbo.Worker;

--3. Write SQL Query to Display Unique DEPARTMENT Values from the Worker Table.
SELECT DISTINCT(Department) FROM techbeamers.dbo.Worker;

--4. Write SQL Query to Display the First 3 Chars of FIRST_NAME from the Worker Table.
SELECT left(First_Name,3) as [First 3 Chars of FIRST_NAME] FROM techbeamers.dbo.Worker;
select SUBSTRING(first_name,1,3) as [First 3 Chars of FIRST_NAME] from techbeamers.dbo.Worker;

--5. Write SQL Query to Find the Position of Alphabet ‘a’ in the FIRST_NAME Column.
--select instr(first_name,'a') from techbeamers.dbo.Worker;  =>mysql
--select position(first_name,'a') from techbeamers.dbo.Worker; =>mysql
select charindex('a',First_Name) from techbeamers.dbo.Worker; -- sql

--6. Write SQL Query to Fetch FIRST_NAME from the Worker Table With No White Spaces on the Right.
select TRIM(first_name) as [trim] from techbeamers.dbo.Worker;
select RTRIM(first_name) as [R_trim] from techbeamers.dbo.Worker;

--7. Write SQL Query to List DEPARTMENT from the Worker Table With No White Spaces on the Left.
select LTRIM(Department) as [L_trim] from techbeamers.dbo.Worker;

--8.Write SQL Query to Display Unique DEPARTMENT Values and Their Lengths from the Worker Table.
select distinct(Department),LEN(department) as dept_len from techbeamers.dbo.Worker;

--9.Write SQL Query to Replace ‘a’ with ‘A’ in FIRST_NAME from the Worker Table.
select REPLACE(First_Name,'a','A') from techbeamers.dbo.Worker;

--10. Write SQL Query to Combine FIRST_NAME and LAST_NAME into COMPLETE_NAME.
select CONCAT(first_name,' ',Last_Name) as COMPLETE_NAME from techbeamers.dbo.Worker;
select first_name+' '+Last_Name as COMPLETE_NAME from techbeamers.dbo.Worker;

--11. Write SQL Query to Print Worker Details Ordered by FIRST_NAME Ascending and DEPARTMENT Descending.
select First_Name,Department from techbeamers.dbo.Worker 
order by First_Name , Department desc;

--12. Write SQL Query to Print Worker Details Ordered by FIRST_NAME Descending and DEPARTMENT Ascending.
select First_Name,Department from techbeamers.dbo.Worker 
order by First_Name , Department desc;

--13. Write SQL Query to Print Worker Details with First Names “Vipul” and “Satish”.
select * from techbeamers.dbo.Worker
where First_Name in ('vipul','satish');

--14. Write SQL Query to Print Worker Details Excluding First Names (“Vipul” and “Satish”).
select * from techbeamers.dbo.Worker
where First_Name not in ('vipul','satish');

--15. Write SQL Query to Print Worker Details with DEPARTMENT Name as “Admin”.
select * from techbeamers.dbo.Worker
where Department = 'Admin';

--16. Write SQL Query to Print Worker Details Whose FIRST_NAME Contains ‘a’.
select * from techbeamers.dbo.Worker
where First_Name like  '%a%';

SELECT *
FROM techbeamers.dbo.Worker
WHERE FIRST_NAME LIKE '%a%';

--17. Write SQL Query to List Worker Info Whose FIRST_NAME Ends with ‘a’.
select * from techbeamers.dbo.Worker
where First_Name like '%a';


--18. Write SQL Query to Fetch Workers Whose FIRST_NAME Ends with ‘h’ and Has 6 Letters.
select * 
from techbeamers.dbo.Worker
where First_Name like '%h' 
and LEN(first_name) = 6;

SELECT *
FROM techbeamers.dbo.Worker
WHERE LEN(FIRST_NAME) = 6
  AND FIRST_NAME LIKE '%h';

--19. Write SQL Query to Show Worker Info Whose SALARY is Between 100000 & 500000.
select * from techbeamers.dbo.Worker 
where Salary between 100000 and 500000;

--20. Write SQL Query to Display Workers Who Joined in Feb 2021.
select  * from techbeamers.dbo.Worker
where Joining_Date = '2021-02-20 09:00:00';

--21. Write SQL Query to Print Employee Count in ‘Admin’ Department.
select department,COUNT(worker_id) [Employee Count] from techbeamers.dbo.Worker
where Department = 'admin'
group by Department;

--22. Write SQL Query to Fetch Worker Names with Salaries >= 50000 and <= 100000.
select First_Name,Last_Name,Salary from techbeamers.dbo.Worker
where Salary >=50000 and Salary<=100000;

select First_Name,Last_Name,Salary from techbeamers.dbo.Worker
where Salary between 50000  and 100000;


--23. Write SQL Query to List Worker Count Per Department in Descending Order.
select department , COUNT(worker_id)[Worker Count Per Department] from techbeamers.dbo.Worker
group by Department
order by COUNT(worker_id) desc;

--24. Write SQL Query to Print Worker Details Who Are Also Managers.
select * from techbeamers.dbo.Worker as W
inner join techbeamers.dbo.Title as t
on W.Worker_id=t.Worker_Ref_ID
where t.Worker_Title='Manager';

--25. Write SQL Query to Fetch Duplicate Records with Matching Data in Specific Fields of a Table.
select Worker_Title,Affected_From,COUNT(*) from techbeamers.dbo.Title
group by Worker_Title,Affected_From
having COUNT(*)>1;

select Worker_Title,COUNT(*) from techbeamers.dbo.Title
group by Worker_Title
having COUNT(*)>1;

select * from techbeamers.dbo.Title
--26. Write SQL Query to Show Only Odd Rows from a Table 
--✌✌❌❌

select * from techbeamers.dbo.Worker
where Worker_id%2<>0;

--27. Write SQL Query to Show Only Even Rows from a Table.
select * from techbeamers.dbo.Worker
where Worker_id % 2 = 0;

--28. Write SQL Query to Clone a New Table from Another Table.
select * into techbeamers.dbo.Worker_Clone from techbeamers.dbo.Worker;

select * from techbeamers.dbo.worker_clone;
--29. Write SQL Query to Display Intersecting Records of Two Tables.
select * from techbeamers.dbo.Worker
intersect 
select * from techbeamers.dbo.Worker_Clone;

--30. Write SQL Query to Show Records from One Table That Are Not Present in Another Table.
select * from techbeamers.dbo.Worker
except
select * from techbeamers.dbo.Worker_Clone;

--31. Write SQL Query to Show the Current Date and Time.
select CURRENT_TIMESTAMP as [Current Date and Time];

--32. Write SQL Query to Show the Top n (say 10) Records of a Table.
select top 5 Worker_id,First_Name, salary from techbeamers.dbo.Worker
order by Salary desc;

--33. Write SQL Query to Determine the Nth (say n=5) Highest Salary. 
--❌❌✌✌
SELECT TOP 1 worker_id,Salary
FROM (
 SELECT DISTINCT TOP 5 worker_id,Salary
 FROM techbeamers.dbo.Worker 
 ORDER BY Salary DESC
 ) as dummy
ORDER BY Salary ASC;

WITH CTE AS
(SELECT * ,
DENSE_RANK() OVER(ORDER BY SALARY DESC) [SALARY_RANK]
 FROM  TECHBEAMERS.DBO.WORKER)

SELECT * FROM CTE
WHERE SALARY_RANK = 5;

--34. Write SQL Query to Determine 5th Highest Salary Without Using TOP or Limit.
select Salary from techbeamers.dbo.Worker w1 
where 5 =(select distinct count(w2.Salary) from techbeamers.dbo.worker w2
where w2.Salary>w1.Salary);

--35. Write SQL Query to Fetch the List of Employees with the Same Salary.
select  distinct w1.Worker_id,w1.First_Name,w1.Last_Name,w1.Department,w1.Salary from techbeamers.dbo.Worker w1 
join techbeamers.dbo.Worker w2
on w1.Salary=w2.Salary and w1.Worker_id <> w2.Worker_id;

--36. Write SQL Query to List the Employee with the Second-Highest Salary.
SELECT max(Salary) AS [Second-Highest Salary] from TECHBEAMERS.DBO.Worker
where Salary not in (Select max(Salary) from techbeamers.DBO.Worker);


--37. Write SQL Query to Display One Row Twice in the Results from a Table.
SELECT * FROM techbeamers.DBO.Worker
UNION ALL
SELECT * FROM techbeamers.DBO.Worker;

--38. Write SQL Query to Fetch Intersecting Records of Two Tables.
SELECT * FROM techbeamers.DBO.Worker
INTERSECT 
SELECT * FROM techbeamers.DBO.Worker_Clone;

SELECT * FROM techbeamers.DBO.Worker
INTERSECT 
SELECT * FROM techbeamers.DBO.Worker;

--39. Write SQL Query to Fetch the First 50% of Records from a Table.
SELECT * FROM techbeamers.DBO.Worker
WHERE Worker_id <= (SELECT COUNT(WORKER_ID)/2 
					FROM techbeamers.DBO.Worker);


--40. Write SQL Query to Fetch Departments with Less than Five People in Them.
SELECT Department,COUNT(WORKER_ID) [COUNT OF WORKER]
FROM techbeamers.DBO.Worker
 GROUP BY Department
 HAVING COUNT(WORKER_ID)<5;

--41. Write SQL Query to Show All Departments with the Number of People in There.
SELECT Department,COUNT(WORKER_ID) [COUNT OF WORKER]
FROM techbeamers.DBO.Worker
 GROUP BY Department;
--42. Write SQL Query to Show the Last Record from a Table.
SELECT  * FROM techbeamers.DBO.Worker
WHERE Joining_Date = (SELECT (MAX(Joining_Date)) FROM techbeamers.DBO.Worker);

SELECT * FROM techbeamers.DBO.Worker
WHERE Worker_id = (SELECT MAX(WORKER_ID) FROM techbeamers.DBO.Worker);
--43. Write SQL Query to Fetch the First Row of a Table.
SELECT * FROM techbeamers.DBO.Worker
WHERE  Worker_id = 1;
--44. Write SQL Query to Fetch the Last Five Records from a Table.
select top 5 * from techbeamers.dbo.Worker
order by Worker_id desc;
--45. Write SQL Query to Show Employees with the Highest Salary 
--   in Each Department.
select department,max(salary) from techbeamers.dbo.Worker
group by Department;

select * from techbeamers.dbo.Worker w1
where Salary = (select max(Salary) from techbeamers.dbo.Worker w2
				where w1.Department=w2.Department);

--46. Write SQL Query to Fetch the Top Three Max Salaries from a Table.
WITH SalaryRank AS (
    SELECT 
        Salary,
        DENSE_RANK() OVER (ORDER BY Salary DESC) AS salary_rank
    FROM techbeamers.dbo.Worker
)
SELECT distinct Salary
FROM SalaryRank
WHERE salary_rank <= 3
order by Salary desc;


select distinct * from techbeamers.dbo.Worker w1
where 3 >=(select count(distinct Salary) from techbeamers.dbo.worker w2
			where w1.Salary <= w2.Salary )
			order by w1.Salary desc;

SELECT DISTINCT TOP 3 salary
FROM techbeamers.dbo.Worker
ORDER BY Salary DESC;


SELECT *
FROM techbeamers.dbo.Worker
WHERE Salary IN (
    SELECT DISTINCT TOP 3 Salary
    FROM techbeamers.dbo.Worker
    ORDER BY Salary DESC
)
ORDER BY Salary DESC;

--47. Write SQL Query to Fetch the Three Min Salaries from a Table.
select * from techbeamers.dbo.Worker w1
where 3 >= (select count(distinct salary) from techbeamers.dbo.Worker w2
			where w1.salary >= w2.salary )
			order by salary asc;

select distinct top 3 salary 
from techbeamers.dbo.Worker
order by salary asc;

select * from techbeamers.dbo.Worker
where Salary in (
			select distinct top 3 salary 
			from techbeamers.dbo.Worker
			order by salary asc
)
order by Salary  asc;
--48. Write SQL Query to Fetch the Nth Max Salaries from a Table.

 -- Set the value of n
WITH vars AS (SELECT 6 AS n)
-- Use the variable in a query
SELECT DISTINCT Salary FROM techbeamers.dbo.Worker a
WHERE (SELECT n FROM vars) >=
						(SELECT COUNT(DISTINCT Salary) FROM techbeamers.dbo.Worker b 
						WHERE a.Salary <= b.Salary) 
						ORDER BY a.Salary DESC;


--49. Write SQL Query to Fetch Departments and Their Total Salaries.
SELECT DEPARTMENT, sum(Salary)[Total Salaries] from techbeamers.dbo.Worker 
group by DEPARTMENT;

--50. Write SQL Query to Fetch Workers with the Highest Salary.
SELECT * from techbeamers.dbo.Worker
WHERE SALARY=(SELECT max(SALARY) from techbeamers.dbo.Worker);