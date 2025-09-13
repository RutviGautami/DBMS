USE LAB;

SELECT * FROM DEPT;
SELECT * FROM PERSON;
--Part – A: 
--1. Combine information from Person and Department table using cross join or Cartesian product. 
SELECT * 
FROM PERSON , DEPT ; 

--2. Find all persons with their department name 
SELECT PERSON.PersonName , DEPT.DepartmentName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

--3. Find all persons with their department name & code. 
SELECT PERSON.PersonName , DEPT.DepartmentName,DEPT.DepartmentCode
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

--4. Find all persons with their department code and location. 
SELECT PERSON.PersonName ,DEPT.DepartmentCode, DEPT.Location
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;

--5. Find the detail of the person who belongs to Mechanical department. 
SELECT *
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DepartmentName = 'Mechanical';

--6. Final person’s name, department code and salary who lives in Ahmedabad city.
SELECT PERSON.PersonName ,DEPT.DepartmentCode, Salary
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE City = 'Ahemdabad';

--7. Find the person's name whose department is in C-Block. 
SELECT PERSON.PersonName , DEPT.Location
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DEPT.Location = 'C-Block';

--8. Retrieve person name, salary & department name who belongs to Jamnagar city. 
SELECT PERSON.PersonName ,DEPT.DepartmentName, Salary
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE City = 'Jamnagar';

--9. Retrieve person’s detail who joined the Civil department after 1-Aug-2001. 
SELECT *
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE JoiningDate > '2001-08-01';

--10. Display all the person's name with the department whose joining date difference with the current date 
--is more than 365 days. 
SELECT *
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DATEDIFF(DAY,JoiningDate,GETDATE()) > 365;

--11. Find department wise person counts. 
SELECT COUNT(PersonName),DepartmentName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DepartmentName;

--12. Give department wise maximum & minimum salary with department name. 
SELECT MAX(Salary) AS MAXI,MIN(Salary) AS MINI,DepartmentName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DepartmentName;

--13. Find city wise total, average, maximum and minimum salary. 
SELECT MAX(Salary) AS MAXI,MIN(Salary) AS MINI,AVG(Salary) AS AVGE,DepartmentName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY DepartmentName;

--14. Find the average salary of a person who belongs to Ahmedabad city. 
SELECT AVG(Salary) AS AVGE,DepartmentName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID                                                                    #
WHERE City = 'Ahemdabad'                                                                                                      #
GROUP BY DepartmentName;                                                                                                  #
###############################################################

--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In 
--single column)
SELECT PersonName + 'lives in ' + City + 'and works in ' + DepartmentName + 'Department.'
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;
--Part – B: 
--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In 
--single column) 
SELECT PersonName + ' earns ' + Salary + ' from  ' + DepartmentName + 'Department monthly.'
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID;
--2. Find city & department wise total, average & maximum salaries.
SELECT City, DepartmentName ,SUM(Salary) AS total_salary,AVG(Salary) AS average_salary,MAX(Salary) AS max_salary
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
GROUP BY  City, DepartmentName;
--3. Find all persons who do not belong to any department.
SELECT City, DepartmentName ,PersonName
FROM PERSON 
JOIN DEPT
ON PERSON.DepartmentID = DEPT.DepartmentID
WHERE DepartmentName IS NULL;
--4. Find all departments whose total salary is exceeding 100000. 
--Part – C: 
--1. List all departments who have no person. 
--2. List out department names in which more than two persons are working. 
--3. Give a 10% increment in the computer department employee’s salary. (Use Update) 