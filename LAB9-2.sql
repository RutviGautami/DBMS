  --String functions 
        USE LAB;
--Part – A: 
--1. Find the length of following. (I) NULL    (II) ‘   hello     ’   (III)  Blank 
		SELECT LEN(NULL);
		SELECT LEN('  HELLO  ');
		SELECT LEN('BLANK');

--2. Display your name in lower & upper case. 
       SELECT LOWER('RUTVI');
	   SELECT UPPER('RUTVI');

--3. Display first three characters of your name.
       SELECT LEFT('RUTVI',3);
	   SELECT SUBSTRING('RUTVI',1,3);

--4. Display 3rd to 10th character of your name.
       SELECT SUBSTRING('RUTVI',3,10);

--5. Write a query to convert ‘abc123efg’ to ‘abcXYZefg’ & ‘abcabcabc’ to ‘ab5ab5ab5’ using REPLACE.
        SELECT REPLACE('abc123efg','123','XYZ');
		SELECT REPLACE('abcabcabc','c','5');

--6. Write a query to display ASCII code for ‘a’,’A’,’z’,’Z’, 0, 9. 
        SELECT ASCII('a'),ASCII('A'),ASCII('z'),ASCII('Z'),ASCII('0'),ASCII('9');

--7. Write a query to display character based on number 97, 65,122,90,48,57. 
        SELECT ASCII('97');

--8. Write a query to remove spaces from left of a given string ‘ hello world  ‘.
        SELECT LTRIM(' hello world ');

--9. Write a query to remove spaces from right of a given string ‘ hello world  ‘. 
        SELECT RTRIM(' hello world ');

--10. Write a query to display first 4 & Last 5 characters of ‘SQL Server’.
       SELECT LEFT('SQL Server',4);
       SELECT RIGHT('SQL Server',5);

--11. Write a query to convert a string ‘1234.56’ to number (Use cast and convert function). 
      SELECT CAST(1234.56 AS INT);
      SELECT CONVERT(INT,1234.56);

--12. Write a query to convert a float 10.58 to integer (Use cast and convert function).
      SELECT CAST(10.58 AS INT);
      SELECT CONVERT(INT,10.58);

--13. Put 10 space before your name using function.
        SELECT SPACE(10) + 'RUTVI' ;

--14. Combine two strings using + sign as well as CONCAT (). 
      SELECT CONCAT('GAUTAMI','RUTVI');

--15. Find reverse of “Darshan”.
      SELECT REVERSE('DARSHAN');

--16. Repeat your name 3 times
       SELECT REPLICATE('RUTVI',3);  

--Part – B: Perform following queries on EMP_MASTER table. 
--1. Find the length of EMP Name and City columns. 
        SELECT LEN(EMPNAME),LEN(CITY)
        FROM EMP_MASTER;

--2. Display EMP Name and City columns in lower & upper case.
        SELECT UPPER(EMPNAME),UPPER(CITY)
        FROM EMP_MASTER;

--3. Display first three characters of EMP Name column.
        SELECT LEFT(EMPNAME,3)
        FROM EMP_MASTER;

--4. Display 3rd to 10th character of city column.
        SELECT SUBSTRING(CITY,3,10)
        FROM EMP_MASTER;

--5. Write a query to display first 4 & Last 5 characters of EMP Name column. 
        SELECT LEFT(EMPNAME,4) AS FIRST_4,RIGHT(EMPNAME,5) AS LAST_5
        FROM EMP_MASTER;

--Part – C: Perform following queries on EMP_MASTER table. 
--1. Put 10 space before EMP Name using function. 
        SELECT SPACE(10) + EMPNAME
        FROM EMP_MASTER;

--2. Combine EMP Name and city columns using + sign as well as CONCAT (). 
        SELECT EMPNAME + CITY
        FROM EMP_MASTER;

        SELECT CONCAT(EMPNAME,CITY)
        FROM EMP_MASTER;

--3. Combine all columns using + sign as well as CONCAT ().
        SELECT EmpNo + EmpName + JoiningDate + Salary + Commission + City + DeptCode
        FROM EMP_MASTER;

        SELECT CONCAT(EmpNo , EmpName , JoiningDate , Salary , Commission , City , DeptCode)
        FROM EMP_MASTER;

--4. Combine the result as < EMP Name > Lives in <City>. 
        SELECT CONCAT_WS(' ',EMPNAME  1,'lives in',CITY)
        FROM EMP_MASTER;

--5. Combine the result as ‘EMP no of < EMP Name> is <EmpNo> . 
        SELECT CONCAT_WS(' ','EMP no of',EMPNAME,'is',EMPNO)
        FROM EMP_MASTER;

--6. Retrieve the names of all employee where the third character of the Name is a vowel. 
         SELECT EMPNAME
         FROM EMP_MASTER
         WHERE SUBSTRING(EMPNAME,3,1) IN ('A','E','I','O','U');

--7. Concatenate the name and city of students who have a name that ends with the letter 'r' and a city that 
--starts with 'R'.
        SELECT CONCAT_WS(' ',EMPNAME,CITY)
        FROM EMP_MASTER
        WHERE EMPNAME LIKE '%r' AND CITY LIKE 'R%';