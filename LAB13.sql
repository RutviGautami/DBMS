--Lab 13 Implement Advanced level Joins  
-- Create following table (Using Design Mode) 
 
--Author   
--Column Name Data Type Constraints 
--AuthorID INT Primary Key 
--AuthorName VARCHAR(100) NOT NULL 
--Country VARCHAR(50) NULL 
 
 
--Publisher 


 
 CREATE TABLE AUTHOR(
 AUTHORID INT NOT NULL PRIMARY KEY,
 AUTHORNAME VARCHAR(100) NOT NULL,
 COUNTRY VARCHAR(50) NULL
 );

INSERT INTO AUTHOR VALUES
(1,'Chetan Bhagat','India'),
(2,'Arundhati Roy','India'),
(3,'Amish Tripathi','India'), 
(4,'Ruskin Bond','India'), 
(5,'Jhumpa Lahiri','India'), 
(6,'Paulo Coelho','Brazil'), 
(7,'Sudha Murty','India'); 
 
 CREATE TABLE PUBLISHER(
 PUBLISHERID INT NOT NULL PRIMARY KEY,
 PUBLISHERNAME VARCHAR(20) NOT NULL UNIQUE,
 CITY VARCHAR(20) NOT NULL);


 INSERT INTO PUBLISHER VALUES
(1,'Rupa Publications','New Delhi'), 
(2,'Penguin India','Gurugram'), 
(3,'HarperCollins India','Noida'), 
(4,'Aleph Book Company','New Delhi'); 
 
 CREATE TABLE BOOK(
 BOOKID INT Primary Key ,
 TITLE VARCHAR(30) NOT NULL,
 AUTHORID INT NOT NULL Foreign Key REFERENCES AUTHOR(AuthorID),
 PUBLISHERID INT NOT NULL  Foreign Key REFERENCES PUBLISHER(PublisherID) ,
 PRICE DECIMAL NOT NULL,
 PUBLICATIONYEAR INT NOT NULL,
 );
--BookID Title AuthorID PublisherID Price PublicationYear 
INSERT INTO BOOK VALUES
(101,'Five Point Someone',1,1,'250.00',2004),
(102,'The God of Small Things',2,2,'350.00',1997), 
(103,'Immortals of Meluha',3,3,'300.00',2010),
(104,'The Blue Umbrella',4,1,'180.00',1980), 
(105,'The Lowland',5,2,'400.00',2013),
(106,'Revolution 2020',1,1,'275.00',2011), 
(107,'Sita: Warrior of Mithila',3,3,'320.00',2017), 
(108,'The Room on the Roof',4,4,'200.00',1956);
SELECT * FROM AUTHOR
SELECT * FROM PUBLISHER
SELECT * FROM BOOK

---------------------------------------------------------------- Part – A ---------------------------------------------------------------------
--1. List all books with their authors.
SELECT b.Title, a.AuthorName
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID;

--2. List all books with their publishers. 
SELECT b.Title, p.PublisherName
FROM Book b
JOIN Publisher p ON p.PublisherID = b.PublisherID;

--3. List all books with their authors and publishers. 
SELECT b.Title, a.AuthorName, p.PublisherName
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID
JOIN Publisher p ON p.PublisherID = b.PublisherID;

--4. List all books published after 2010 with their authors and publisher and price. 
SELECT b.Title, a.AuthorName, p.PublisherName,b.Price,b.PublicationYear
FROM Book b
JOIN Author a ON b.AuthorID = a.AuthorID
JOIN Publisher p ON p.PublisherID = b.PublisherID
WhERE b.PublicationYear>2010

--5. List all authors and the number of books they have written. 
SELECT a.AuthorName, COUNT(b.BookID) AS NoOfBooks
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorName;

--6. List all publishers and the total price of books they have published. 
SELECT p.publisherName ,SUM(b.Price) AS total_price
FROM Publisher p
JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY  p.publisherName

--7. List authors who have not written any books.
SELECT a.AuthorName
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
WHERE b.BookID IS NULL;

--8. Display total number of Books and Average Price of every Author.
SELECT a.AuthorName, COUNT(b.BookID) AS TotalBooks, AVG(b.Price) AS AvgPrice
FROM Author a
LEFT JOIN Book b ON a.AuthorID = b.AuthorID
GROUP BY a.AuthorName;

--9. lists each publisher along with the total number of books they have published, sorted from highest to 
--lowest. 
SELECT p.PublisherName, COUNT(b.BookID) AS TotalBooks
FROM Publisher p
JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY  p.publisherName
ORDER BY TotalBooks DESC

--10. Display number of books published each year. 
SELECT b.PublicationYear, COUNT(*) AS NoOfBooks
FROM Book b
GROUP BY  b.PublicationYear
ORDER BY  b.PublicationYear;

----------------------------------------------------------------Part – B ------------------------------------------------------------------
--1. List the publishers whose total book prices exceed 500, ordered by the total price.
SELECT p.publisherName ,SUM(b.Price) AS total_price
FROM Publisher p
JOIN Book b ON p.PublisherID = b.PublisherID
GROUP BY  p.publisherName
HAVING SUM(b.Price)>500.00
ORDER BY SUM(b.Price) 

--2. List most expensive book for each author, sort it with the highest price. 
SELECT b.Title,a.AuthorName,b.Price
FROM Author a
JOIN Book b ON a.AuthorID = b.AuthorID
WHERE b.Price = (
    SELECT MAX(b2.Price)
    FROM Book b2
    WHERE b2.AuthorID = b.AuthorID
)
ORDER BY b.Price DESC

-------------------------------------------------- Part – C ------------------------------------------
--Create table as per following schema with proper validation and try to insert data which violate your validation.
--1. Emp_info(Eid, Ename, Did, Cid, Salary, Experience) 
--Dept_info(Did, Dname) 
--City_info(Cid, Cname, Did)) 
--District(Did, Dname, Sid) 
--State(Sid, Sname, Cid) 
--Country(Cid, Cname) 

-- Country Table
CREATE TABLE Country (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL UNIQUE
);

-- State Table
CREATE TABLE States(
    Sid INT PRIMARY KEY,
    Sname VARCHAR(50) NOT NULL,
    Cid INT,
    FOREIGN KEY (Cid) REFERENCES Country(Cid)
);

-- District Table
CREATE TABLE District (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL,
    Sid INT,
    FOREIGN KEY (Sid) REFERENCES States(Sid)
);

-- City Table
CREATE TABLE City_info (
    Cid INT PRIMARY KEY,
    Cname VARCHAR(50) NOT NULL,
    Did INT,
    FOREIGN KEY (Did) REFERENCES District(Did)
);

-- Department Table
CREATE TABLE Dept_info (
    Did INT PRIMARY KEY,
    Dname VARCHAR(50) NOT NULL UNIQUE
);

-- Employee Table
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
INSERT INTO Country VALUES
(1, 'India'),(2, 'USA'),(3, 'UK'),(4, 'Germany'),(5, 'Japan');
INSERT INTO States VALUES 
(101, 'Gujarat', 1), (102, 'Maharashtra', 1), (103, 'California', 2), (104, 'Texas', 2), (105, 'Tokyo Prefecture', 5);
INSERT INTO District VALUES (201, 'Ahmedabad', 101),(202, 'Mumbai', 102),(203, 'Los Angeles', 103), (204, 'Houston', 104), (205, 'Shinjuku', 105);
INSERT INTO City_info VALUES (301, 'Navrangpura', 201), (302, 'Andheri', 202), (303, 'Hollywood', 203), (304, 'Downtown', 204), (305, 'Shibuya', 205);
INSERT INTO Dept_info VALUES (401, 'IT'),(402, 'HR'),(403, 'Finance'), (404, 'Marketing'),(405, 'Operations');
INSERT INTO Emp_info VALUES (1, 'Amit', 401, 301, 50000, 5),(2, 'Priya', 402, 302, 45000, 3), (3, 'John', 403, 303, 70000, 8),(4, 'Sara', 404, 304, 60000, 6), (5, 'Kenji', 405, 305, 80000, 10);

--3. Display employeename, departmentname, Salary, Experience, City, District, State and country of all 
--employees. 
SELECT e.Ename, 
       d.Dname AS DepartmentName, 
       e.Salary, 
       e.Experience, 
       c.Cname AS City, 
       dis.Dname AS District, 
       s.Sname AS States, 
       co.Cname AS Country
FROM Emp_info e
JOIN Dept_info d ON e.Did = d.Did
JOIN City_info c ON e.Cid = c.Cid
JOIN District dis ON c.Did = dis.Did
JOIN States s ON dis.Sid = s.Sid
JOIN Country co ON s.Cid = co.Cid;
