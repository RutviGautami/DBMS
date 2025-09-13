--Perform SQL queries to implement constraints 
USE LAB;
--Part – A: 
--Create below table with following constraints 
--1. Do not allow SPI more than 10 
--2. Do not allow Bklog less than 0. 
--3. Enter the default value as ‘General’ in branch to all new records IF no other value is specified. 
--4. Try to update SPI of Raju from 8.80 to 12. 
--5. Try to update Bklog of Neha from 0 to -1
--STU_MASTER 
-- Rno(PK) Name Branch SPI Bklog 
--101 Raju CE 8.80 0 
--102 Amit CE 2.20 3 
--103 Sanjay ME 1.50 6 
--104 Neha EC 7.65 0 
--105 Meera EE 5.52 2 
--106 Mahesh  4.50 3 
CREATE TABLE STU_MASTER(
	Rno INT PRIMARY KEY,
	NAME CHAR(20) ,
	BRANCH CHAR(10) DEFAULT 'GENERAL',
	SPI DECIMAL(3,2) CHECK (SPI <= 10) ,
	BKLOG INT  CHECK (BKLOG >= 0)
	);
	SELECT * FROM STU_MASTER;

	UPDATE STU_MASTER
	SET SPI = 12
	WHERE NAME = 'RAJU';

	UPDATE STU_MASTER
	SET BKLOG = -1
	WHERE NAME = 'NEHA';
--Part – B: Create table as per following schema with proper validation and try to insert data which violate your 
--validation. 
--1. Emp_details(Eid, Ename, Did, Cid, Salary, Experience) 
CREATE TABLE EMP_DETAILS(
EID INT PRIMARY KEY,
ENAME CHAR(5),
DID INT NOT NULL,
EXPERIENCE INT CHECK(EXPERIENCE >= 2)
);
INSERT INTO EMP_DETAILS VALUES
(1,'XYZ',NULL,2),
(1,'XYZ',4,1);
--Dept_details(Did, Dname) 
CREATE TABLE DEPT_DETAILS(
DID INT PRIMARY KEY,
DNAME CHAR(5),
);
INSERT INTO DEPT_DETAILS VALUES
(NULL,'XYZ');
--City_details(Cid, Cname) 
CREATE TABLE CITY_DETAILS(
CID INT PRIMARY KEY,
CNAME CHAR(5) NOT NULL
);
INSERT INTO CITY_DETAILS VALUES
(1,NULL);
--Part – C: Create table as per following schema with proper validation and try to insert data which violate your 
--validation. 
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience) 
--Dept_info(Did, Dname) 
--City_info(Cid, Cname, Did)) 
--District(Did, Dname, Sid) 
--State(Sid, Sname, Cid) 
--Country(Cid, Cname) 
CREATE TABLE Country (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL
);

CREATE TABLE State (
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50) NOT NULL,
    Cid INT,
    FOREIGN KEY (Cid) REFERENCES Country(Cid)
);

CREATE TABLE District (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    Sid INT,
    FOREIGN KEY (Sid) REFERENCES State(Sid)
);

CREATE TABLE Dept_info (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL
);

CREATE TABLE City_info (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL,
    Did INT,
    FOREIGN KEY (Did) REFERENCES District(Did)
);

CREATE TABLE Emp_info (
    Eid INT PRIMARY KEY,
    Ename VARCHAR(50) NOT NULL,
    Did INT,
    Cid INT,
    Salary DECIMAL(10,2) CHECK (Salary > 0),
    Experience INT CHECK (Experience >= 0),
    FOREIGN KEY (Did) REFERENCES Dept_info(Did),
    FOREIGN KEY (Cid) REFERENCES City_info(Cid)
);
--2. Insert 5 records in each table. 
-- Country
INSERT INTO Country VALUES
(1, 'India'),
(2, 'USA'), 
(3, 'Germany'), 
(4, 'Japan'),
(5, 'Brazil');

INSERT INTO State VALUES 
(10, 'Gujarat', 1),
(11, 'California', 2),
(12, 'Bavaria', 3), 
(13, 'Tokyo', 4),
(14, 'São Paulo', 5);

INSERT INTO District VALUES
(100, 'Rajkot', 10),
(101, 'LA County', 11),
(102, 'Munich', 12),
(103, 'Shinjuku', 13),
(104, 'Campinas', 14);

INSERT INTO Dept_info VALUES 
(201, 'HR'),
(202, 'Finance'),
(203, 'IT'),
(204, 'Marketing'),
(205, 'Sales');

INSERT INTO City_info VALUES 
(301, 'Rajkot City', 100),
(302, 'Los Angeles', 101),
(303, 'Munich City', 102),
(304, 'Tokyo City', 103),
(305, 'Campinas City', 104);

INSERT INTO Emp_info VALUES 
(1, 'Alice', 201, 301, 50000, 5),
(2, 'Bob', 202, 302, 60000, 3),
(3, 'Charlie', 203, 303, 70000, 7),
(4, 'Diana', 204, 304, 80000, 2),
(5, 'Ethan', 205, 305, 55000, 4);
--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all 
--employees. 
SELECT 
    E.Ename AS EmployeeName,
    D.Dname AS DepartmentName,
    E.Salary,
    E.Experience,
    C.Cname AS City,
    Dist.Dname AS District,
    S.Sname AS State,
    Ctry.Cname AS Country
FROM Emp_info E
JOIN Dept_info D ON E.Did = D.Did
JOIN City_info C ON E.Cid = C.Cid
JOIN District Dist ON C.Did = Dist.Did
JOIN State S ON Dist.Sid = S.Sid
JOIN Country Ctry ON S.Cid = Ctry.Cid;