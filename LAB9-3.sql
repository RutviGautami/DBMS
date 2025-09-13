--Date Functions 
USE LAB;
--Part – A: 
--1. Write a query to display the current date & time. Label the column Today_Date.
SELECT GETDATE() AS TODAY;
--2. Write a query to find new date after 365 day with reference to today. 
SELECT DATEADD(DAY,365,GETDATE());
--3. Display the current date in a format that appears as may 5 1994 12:00AM. 
SELECT FORMAT(GETDATE(),'MMM dd yyyy hh:mm tt');
--4. Display the current date in a format that appears as 03 Jan 1995.
SELECT FORMAT(GETDATE(),'dd MMM yyyy');
--5. Display the current date in a format that appears as Jan 04, 96. 
SELECT FORMAT(GETDATE(),'MMM dd, yy');
--6. Write a query to find out total number of months between 31-Dec-08 and 31-Mar-09. 
SELECT DATEDIFF(MONTH,'31-DEC-08','31-MAR-09');
--7. Write a query to find out total number of hours between 25-Jan-12 7:00 and 26-Jan-12 10:30.
SELECT DATEDIFF(HOUR,'25-Jan-12 7:00','26-Jan-12 10:30');
--8. Write a query to extract Day, Month, Year from given date 12-May-16. 
SELECT DATEPART(DAY,GETDATE()) AS CURRENT_DAY,DATEPART(MONTH,GETDATE()) AS CURRENT_MONTH,DATEPART(YEAR,GETDATE()) AS CURRENT_YEAR;
--9. Write a query that adds 5 years to current date. 
SELECT DATEADD(YEAR,5,GETDATE()) AS ADD_5_YEAR;
--10. Write a query to subtract 2 months from current date. 
SELECT DATEADD(MONTH,-2,GETDATE()) AS SUB_2_MONTH;
--11. Extract month from current date using datename () and datepart () function.
SELECT DATENAME(MONTH,GETDATE()) AS MONTH_BY_DATENAME,DATEPART(MONTH,GETDATE()) AS MONTH_BY_DATEPART;
--12. Write a query to find out last date of current month. 
SELECT EOMONTH(GETDATE()) AS END_OF_MONTH;
--13. Calculate your age in years and months. 
SELECT DATEDIFF(YEAR,'8-JUN-2006',GETDATE()) AS AGE;
--Part – B: Perform following queries on EMP_MASTER table.  
--1. Write a query to find new date after 365 days with reference to JoiningDate. 
SELECT DATEADD(DAY,365,GETDATE()) AS JOININGDATE;
--2. Write a query to find out total number of months between JoiningDate and 31-Mar-09.
SELECT DATEDIFF(MONTH,'31-MAR-09',DATEADD(DAY,365,GETDATE())) AS DIFFERENCE_BETWEEN;
--3. Write a query to find out total number of years between JoiningDate and 14-Sep-10. 
SELECT DATEDIFF(MONTH,'14-SEP-10',DATEADD(DAY,365,GETDATE())) AS DIFFERENCE_BETWEEN;
--Part – C: Perform following queries on EMP_MASTER table. 
--1. Write a query to extract Day, Month, Year from JoiningDate. 
SELECT DATEPART(DAY,DATEADD(DAY,365,GETDATE())) AS JOINING_DAY,DATEPART(MONTH,DATEADD(DAY,365,GETDATE())) AS JOINING_MONTH,DATEPART(YEAR,DATEADD(DAY,365,GETDATE())) AS JOINING_YEAR;
--2. Write a query that adds 5 years to JoiningDate. 
SELECT DATEADD(YEAR,5,DATEADD(DAY,365,GETDATE())) AS ADD_JOINING;
--3. Write a query to subtract 2 months from JoiningDate. 
SELECT DATEADD(MONTH,2,DATEADD(DAY,365,GETDATE())) AS SUB_JOINING;
--4. Extract month from JoiningDate using datename () and datepart () function.
SELECT DATENAME(MONTH,DATEADD(DAY,365,GETDATE())) AS MONTH_BY_DATENAME,DATEPART(MONTH,DATEADD(DAY,365,GETDATE())) AS MONTH_BY_DATEPART;
--5. Select employee who joined between the 1st and 15th of any month in any year. 
SELECT EMPNAME,JOININGDATE
FROM EMP_MASTER
WHERE DATEPART(DAY,JOININGDATE) BETWEEN 1 AND 15;
--6. Find employee whose JoiningDate is the last day of any month. 
SELECT EMPNAME,JOININGDATE
FROM EMP_MASTER
WHERE JOININGDATE = EOMONTH(JOININGDATE) ;
--7. List employee whose JoiningDate is during a leap year. 
SELECT EMPNAME,JOININGDATE
FROM EMP_MASTER
WHERE DATEPART(YEAR,JOININGDATE)%4 = 0 AND NOT DATEPART(YEAR,JOININGDATE)%100 = 0 AND DATEPART(YEAR,JOININGDATE)%400 = 0 ;