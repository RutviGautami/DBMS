USE LAB;
SELECT * FROM STUDENT_DATA;
SELECT * FROM DEPARTMENT;
SELECT * FROM ACADEMIC;

--Part – A: 
--1. Display details of students who are from computer department. 
SELECT *
FROM STUDENT_DATA
WHERE DID IN  (
							SELECT DID 
							FROM DEPARTMENT
							WHERE DNAME = 'Computer'
						);
--2. Displays name of students whose SPI is more than 8.
SELECT NAME
FROM STUDENT_DATA
WHERE RNO IN  (
							SELECT RNO 
							FROM ACADEMIC
							WHERE SPI > 8
						);
--3. Display details of students of computer department who belongs to Rajkot city. 
SELECT *
FROM STUDENT_DATA
WHERE DID IN  (
							SELECT DID 
							FROM DEPARTMENT
							WHERE DNAME = 'Computer'
						) AND CITY = 'Rajkot';
--4. Find total number of students of electrical department. 
SELECT COUNT(RNO) AS TOTAL
FROM STUDENT_DATA
WHERE DID IN  (
							SELECT DID 
							FROM DEPARTMENT
							WHERE DNAME = 'Electrical'
						);
--5. Display name of student who is having maximum SPI. 
SELECT NAME
FROM STUDENT_DATA
WHERE RNO IN  (
							SELECT RNO
							FROM ACADEMIC
							WHERE SPI IN (
													SELECT MAX(SPI) AS MAXI 
													FROM ACADEMIC
												)
							);
--6. Display details of students having more than 1 backlog. 
SELECT *
FROM STUDENT_DATA
WHERE RNO IN  (
							SELECT RNO 
							FROM ACADEMIC
							WHERE BKLOG > 1
						);
--Part – B: 
--1. Display name of students who are either from computer department or from mechanical department. 
SELECT *
FROM STUDENT_DATA
WHERE DID IN  (
							SELECT DID 
							FROM DEPARTMENT
							WHERE DNAME IN ('Computer','Mechanical')
						);
--2. Display name of students who are in same department as 102 studying in. 
SELECT *
FROM STUDENT_DATA
WHERE DID IN  (
							SELECT DID 
							FROM STUDENT_DATA
							WHERE RNO = 102
						);
--Part – C: 
--1. Display name of students whose SPI is more than 9 and who is from electrical department. 
SELECT *
FROM STUDENT_DATA
WHERE RNO IN  (
							SELECT RNO 
							FROM ACADEMIC
							WHERE SPI >9
						)  AND 
			DID IN (
						SELECT DID 
						FROM DEPARTMENT
						WHERE DNAME = 'Electrical'
						);
--2. Display name of student who is having second highest SPI. 
SELECT *
FROM STUDENT_DATA
WHERE RNO IN (
							SELECT RNO 
							FROM ACADEMIC
							WHERE SPI IN ( 
													SELECT MIN(SPI)
													FROM ACADEMIC
													WHERE SPI IN (
																			SELECT TOP 2 SPI
																			FROM ACADEMIC
																			ORDER BY SPI DESC
																			)
													)
						);
--3. Display city names whose students SPI is 9.2 
SELECT CITY
FROM STUDENT_DATA
WHERE RNO IN  (
							SELECT RNO 
							FROM ACADEMIC
							WHERE SPI = 9.2
						);
--4. Find the names of students who have more than the average number of backlogs across all students. 
SELECT *
FROM STUDENT_DATA
WHERE RNO IN (
							SELECT RNO 
							FROM ACADEMIC
							WHERE BKLOG > ( 
														SELECT AVG(BKLOG)
														FROM ACADEMIC
														)
						);
--5. Display the names of students who are in the same department as the student with the highest SPI.
SELECT *
FROM STUDENT_DATA
WHERE DID IN (
						SELECT DID
						FROM STUDENT_DATA
						WHERE RNO IN (
													SELECT RNO
													FROM ACADEMIC
													WHERE SPI IN (
																			SELECT MAX(SPI)
																			FROM ACADEMIC
																			)
													  )
													
						);