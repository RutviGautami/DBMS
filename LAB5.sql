--Alter, Rename Operation 
USE LAB;
--Part – A: 
--Use Deposit table of lab-1. 
 
--DEPOSIT 
--Column_Name DataType 
--ACTNO INT 
--CNAME VARCHAR(50) 
--BNAME VARCHAR(50) 
--AMOUNT DECIMAL(8,2) 
--ADATE DATETIME 
 
--From the above given tables perform the following queries (ALTER, RENAME Operation): 
--1. Add two more columns City VARCHAR (20) and Pincode INT.
ALTER TABLE DEPOSIT
ADD  CITY VARCHAR (20),PINCODE INT;
--2. Add column state VARCHAR(20).
ALTER TABLE DEPOSIT
ADD  STATE VARCHAR(20);
--3. Change the size of CNAME column from VARCHAR (50) to VARCHAR (35). 
ALTER TABLE DEPOSIT
ALTER COLUMN CNAME VARCHAR(35);
--4. Change the data type DECIMAL to INT in amount Column.
ALTER TABLE DEPOSIT
ALTER COLUMN AMOUNT INT;
--5. Delete Column City from the DEPOSIT table.
ALTER TABLE DEPOSIT
DROP COLUMN CITY ;
--6. Rename Column ActNo to ANO.
EXEC SP_RENAME  'DEPOSIT.ActNo','ANO';
--7. Change name of table DEPOSIT to DEPOSIT_DETAIL.
EXEC SP_RENAME 'DEPOSIT','DEPOSIT_DETAIL';
--Part – B: 
--1. Rename Column ADATE to AOPENDATE OF DEPOSIT_DETAIL table. 
EXEC SP_RENAME 'DEPOSIT_DETAIL.ADATE' , 'AOPENDATE';
--2. Delete Column AOPENDATE from the DEPOSIT_DETAIL table.
ALTER TABLE DEPOSIT_DETAIL
DROP COLUMN AOPENDATE;
--3. Rename Column CNAME to CustomerName.
EXEC SP_RENAME 'DEPOSIT_DETAIL.CNAME' ,  'CustomerName';
--4. Add Column country.
ALTER TABLE DEPOSIT_DETAIL
ADD country VARCHAR(50);
--Part – C: 
--Create following table using query according to the definition. 
--STUDENT_DETAIL 
--Column_Name DataType 
--Enrollment_No VARCHAR(20) 
--Name VARCHAR(25) 
--CPI DECIMAL(5,2) 
--Birthdate DATETIME 
CREATE TABLE STUDENT_DETAIL(
Enrollment_No VARCHAR(20) ,
Name VARCHAR(25) ,
CPI DECIMAL(5,2) ,
Birthdate DATETIME, 
);
--From the above given tables perform the following queries (ALTER, RENAME Operation): 
--1. Add two more columns City VARCHAR (20) (Not null) and Backlog INT (Null).
ALTER TABLE STUDENT_DETAIL
ADD CITY VARCHAR(20) NOT NULL,BACKLOG INT;
--2. Add column department VARCHAR (20) Not Null. 
ALTER TABLE STUDENT_DETAIL
ADD DEPARTMENT VARCHAR(20) NOT NULL;
--3. Change the size of NAME column of student_detail from VARCHAR (25) to VARCHAR (35).
ALTER TABLE STUDENT_DETAIL
ALTER COLUMN NAME VARCHAR(35);
--4. Change the data type DECIMAL to INT in CPI Column.
ALTER TABLE STUDENT_DETAIL
ALTER COLUMN CPI INT;
--5. Delete Column City from the student_detail table. 
ALTER TABLE STUDENT_DETAIL
DROP COLUMN CITY;
--6. Rename Column Enrollment_No to ENO. 
EXEC SP_RENAME 'STUDENT_DETAIL.Enrollment_No' , 'ENO';
--7. Change name of table student_detail to STUDENT_MASTER.
EXEC SP_RENAME 'student_detail','STUDENT_MASTER';