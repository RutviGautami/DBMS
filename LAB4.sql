--Select into Operation 
use LAB;
--Part – A:  
--Create table as per following. 
--CRICKET 
--Name City  Age 
--Sachin Tendulkar Mumbai 30 
--Rahul Dravid Bombay 35 
--M. S. Dhoni Jharkhand 31 
--Suresh Raina Gujarat 30 
CREATE TABLE CRICKET(
	NAME VARCHAR(50),
	CITY VARCHAR(50),
	AGE INT
);
INSERT INTO CRICKET VALUES
('Sachin Tendulkar','Mumbai',30),
('Rahul Dravid','Bombay',35),
('M. S. Dhoni','Jharkhand',31),
('Suresh Raina','Gujarat',30);
--1. Create table Worldcup from cricket with all the columns and data. 
SELECT *
INTO WORLDCUP
FROM CRICKET;
--2. Create table T20 from cricket with first two columns with no data.
SELECT NAME,CITY 
INTO T20
FROM CRICKET;
--3. Create table IPL From Cricket with No Data. 
SELECT *
INTO IPL
FROM CRICKET
WHERE (22/7)=3.14;
--4. Select players who are either older than 30 and from 'Mumbai' or exactly 31 years old and not from
--'Bombay', and insert them into a new table PLAYER. 
SELECT *
INTO PLAYER
FROM CRICKET
WHERE (AGE>30 AND CITY='Mumbai') or (AGE=31 AND NOT CITY='Bombay');
--5. Select players whose age is a prime number or their city belongs to India Country, and insert them into 
--a new table PLAYER_INFO. (Consider Cricketer age between 18 to 55) 
SELECT *
INTO PLAYER_INFO
FROM CRICKET
WHERE AGE IN (19,23,29,31,37,41.43,47,53) OR CITY IN ('Mumbai','Bombay','Jarkhand','Gujarat');
--6. Select players whose age is a multiple of 5 and insert them into a new table PLAYER_DATA.
SELECT *
INTO PLAYER_DATA
FROM CRICKET
WHERE AGE % 5 = 0;
--7. Insert the cricketer into IPL table whose city is ‘Jharkhand’ 
INSERT  INTO IPL
SELECT  *
FROM CRICKET
WHERE CITY='Jharkhand';
--Part – B:  
--Create table as per following. 
--EMPLOYEE 
--Name City  Age 
--Jay Patel Rajkot 30 
--Rahul Dave Baroda 35 
--Jeet Patel Surat 31 
--Vijay Raval Rajkot 30 
CREATE TABLE EMPLOYEE(
	NAME VARCHAR(50),
	CITY VARCHAR(50),
	AGE INT
);
INSERT INTO EMPLOYEE VALUES
('Jay Patel','Rajkot',30),
('Rahul Dave','Baroda',35),
('Jeet Patel','BaSuratroda',31),
('Vijay Raval','Rajkot',30);
--1. Create table Employee_detail from Employee with all the columns and data.  
SELECT *
INTO EMPLOYEE_DETAIL
FROM EMPLOYEE;

DROP TABLE EMPLOYEE_DETAIL;
--2. Create table Employee_data from Employee with first two columns with no data.
SELECT NAME,CITY
INTO EMPLOYEE_DATA
FROM EMPLOYEE
WHERE 1=2;
--3. Create table Employee_info from Employee with no Data 
SELECT *
INTO EMPLOYEE_INFO
FROM EMPLOYEE
WHERE 1=2;
--Part – C:  
--Perform following queries on Employee table. 
--1. Insert the Data into Employee_info from Employee whose CITY is Rajkot 
INSERT INTO EMPLOYEE_INFO
SELECT *
FROM EMPLOYEE
WHERE CITY='Rajkot';
--2. Insert the Data into Employee_info from Employee whose age is more than 32. 
INSERT INTO EMPLOYEE_INFO
SELECT *
FROM EMPLOYEE
WHERE AGE > 32;