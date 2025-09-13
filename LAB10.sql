--Lab 10 Implement SQL View 
-- Part – A: Views (First create a view then display all views) 
  USE LAB;

  CREATE TABLE STUDENT_INFO(
  RNO INT,
  ANAME VARCHAR(20),
  BRANCH VARCHAR(10),
  SPI  DECIMAL(3,2),
  BKLOG INT
  );

  INSERT INTO STUDENT_INFO VALUES
(101,'Raju','CE',8.80,0), 
(102,'Amit','CE',2.20,3), 
(103,'Sanjay','ME',1.50,6), 
(104,'Neha','EC',7.65,1), 
(105,'Meera','EE',5.52,2), 
(106,'Mahesh','EC',4.50,3) 

SELECT * FROM STUDENT_INFO;


--1. Create a view Personal with all columns. 
	CREATE VIEW PERSONAL
	AS 
	SELECT *
	FROM STUDENT_INFO;

	SELECT * FROM PERSONAL;

--2. Create a view Student_Details having columns Name, Branch & SPI.  
	CREATE VIEW STUDENT_DETAILS
	AS 
	SELECT ANAME,BRANCH,SPI
	FROM STUDENT_INFO;

	SELECT * FROM STUDENT_DETAILS;

--3. Create a view AcademicData having columns RNo, Name, Branch.
	CREATE VIEW ACADEMIC_DATA
	AS 
	SELECT RNO,ANAME,BRANCH
	FROM STUDENT_INFO;

	SELECT * FROM ACADEMIC_DATA;

--4. Create a view Student_ bklog having all columns but students whose bklog more than 2.
	CREATE VIEW STUDENT_BKLOG
	AS 
	SELECT ANAME,BKLOG
	FROM STUDENT_INFO
	WHERE BKLOG>2;

	SELECT * FROM STUDENT_BKLOG;

--5. Create a view Student_Pattern having RNo, Name & Branch columns in which Name consists of four 
--letters. 
	CREATE VIEW STUDENT_PATTERN
	AS 
	SELECT RNO,ANAME,BRANCH
	FROM STUDENT_INFO
	WHERE ANAME LIKE '____';

	SELECT * FROM STUDENT_PATTERN;

--6. Insert a new record to AcademicData view. (107, Meet, ME) 
	INSERT INTO ACADEMIC_DATA VALUES
	(107,'Meet','ME') 

	SELECT * FROM ACADEMIC_DATA;

--7. Update the branch of Amit from CE to ME in Student_Details view.
	UPDATE STUDENT_DETAILS
	SET BRANCH='ME'
	WHERE ANAME='AMIT';

	SELECT * FROM STUDENT_DETAILS;

--8. Delete a student whose roll number is 104 from AcademicData view. 
	DELETE FROM ACADEMIC_DATA
	WHERE RNO=104;

	SELECT * FROM ACADEMIC_DATA;

--9. Create view for the student whose name starts with M and ends with a, having SPI more than 6 and 
--backlog less than 2. 
     CREATE VIEW STUDENT_NAME
	AS 
	SELECT *
	FROM STUDENT_INFO
	WHERE ANAME LIKE 'M%' AND SPI>6 AND BKLOG<2;

	SELECT * FROM STUDENT_NAME;
--10. Create the view for the students whose name contains vowel. 
    CREATE VIEW VOWEL
	AS 
	SELECT *
	FROM STUDENT_INFO
	WHERE ANAME LIKE '%[A,E,I,O,U]%';

	SELECT * FROM VOWEL;
 
--Part – B: 
--1. Create a view that displays information of all students whose SPI is above 8.5 
      CREATE VIEW STUDENT_IMT
	AS 
	SELECT *
	FROM STUDENT_INFO
	WHERE SPI>8.5;

	SELECT * FROM STUDENT_IMT;

--2. Create a view that displays 0 backlog students.
CREATE VIEW STUDENT_BK
	AS 
	SELECT *
	FROM STUDENT_INFO
	WHERE BKLOG=0;

	SELECT * FROM STUDENT_BK;

--3. Create a view Computerview that displays CE branch data only. 
CREATE VIEW COMPUTER_VIEW
	AS 
	SELECT *
	FROM STUDENT_INFO
	WHERE BRANCH='CE';

	SELECT * FROM COMPUTER_VIEW;

--Part – C: 
--1. Create a view Result_EC that displays the name and SPI of students with SPI less than 5 of branch EC. 
	CREATE VIEW RESULT_EC
AS 
SELECT ANAME,SPI,BRANCH
FROM STUDENT_INFO
WHERE SPI<5 AND BRANCH='EC';

SELECT * FROM RESULT_EC;

--2. Update the result of student MAHESH to 4.90 in Result_EC view. 
    UPDATE RESULT_EC
	SET SPI=4.90
	WHERE ANAME='MAHESH';

	SELECT * FROM RESULT_EC;
--3. Create a view Stu_Bklog with RNo, Name and Bklog columns in which name starts with ‘M’ and having 
--bklogs more than 5. 
CREATE VIEW STU_BKLOG
AS 
SELECT RNO,ANAME,BKLOG
FROM STUDENT_INFO
WHERE ANAME LIKE 'M%'AND BKLOG>5;

SELECT * FROM STUDENT_PATTERN;

--4. Drop Computerview form the database. 
	DROP VIEW COMPUTER_VIEW;