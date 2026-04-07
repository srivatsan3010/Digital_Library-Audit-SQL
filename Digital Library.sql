CREATE DATABASE DigitalLibrary;

USE DigitalLibrary;

-- Create Books, Students, and IssuedBooks (with IssueDate and ReturnDate).

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Category VARCHAR(50),
    PublishedYear INT
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    YearOfStudy INT,
    Email VARCHAR(100)
);

CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY,
    StudentID INT,
    BookID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Books VALUES
(1, 'Database Systems', 'Navathe', 'Science', 2018),
(2, 'Harry Potter', 'J.K. Rowling', 'Fiction', 2005),
(3, 'World History', 'Smith', 'History', 2012),
(4, 'Python Basics', 'John Doe', 'Technology', 2021),
(5, 'Computer Networks', 'Andrew Tanenbaum', 'Technology', 2019),
(6, 'Data Structures', 'Seymour Lipschutz', 'Education', 2017),
(7, 'Artificial Intelligence', 'Stuart Russell', 'Technology', 2020),
(8, 'The Alchemist', 'Paulo Coelho', 'Fiction', 1998),
(9, 'Indian Economy', 'Ramesh Singh', 'Economics', 2022),
(10, 'Operating Systems', 'Galvin', 'Technology', 2016);

SELECT* FROM books;

INSERT INTO Students VALUES
(1001, 'Arun', 'IT', 2, 'arun@gmail.com'),
(1002, 'Priya', 'CSE', 3, 'priya@gmail.com'),
(1003, 'Rahul', 'ECE', 1, 'rahul@gmail.com'),
(1004, 'Sneha', 'IT', 4, 'sneha@gmail.com'),
(1005, 'Karthik', 'CSE', 2, 'karthik@gmail.com'),
(1006, 'Divya', 'EEE', 3, 'divya@gmail.com'),
(1007, 'Vignesh', 'MECH', 1, 'vignesh@gmail.com'),
(1008, 'Anjali', 'IT', 2, 'anjali@gmail.com'),
(1009, 'Surya', 'ECE', 4, 'surya@gmail.com'),
(1010, 'Nisha', 'CSE', 1, 'nisha@gmail.com');

INSERT INTO IssuedBooks VALUES
(1, 1001, 1, '2026-03-01', NULL),
(2, 1002, 2, '2026-03-15', '2026-03-20'),
(3, 1003, 3, '2026-02-01', NULL),
(4, 1001, 4, '2025-01-10', '2025-01-20'),
(5, 1004, 5, '2026-01-12', '2026-01-22'),
(6, 1005, 6, '2026-02-10', NULL),
(7, 1006, 7, '2026-03-05', '2026-03-18'),
(8, 1007, 8, '2026-03-25', NULL),
(9, 1008, 9, '2026-02-15', '2026-02-25'),
(10, 1009, 10, '2026-03-28', NULL);

-- Write a query to find all students who haven't returned a book where the IssueDate was more than 14 days ago and ReturnDate is NULL.

SELECT
    s.StudentID,
    s.StudentName,
    b.Title,
    ib.IssueDate
FROM IssuedBooks ib
JOIN Students s ON ib.StudentID = s.StudentID
JOIN Books b ON ib.BookID = b.BookID
WHERE ib.ReturnDate IS NULL
AND ib.IssueDate < CURDATE() - INTERVAL 14 DAY;

-- Use COUNT and GROUP BY on the Category column to show which genre (e.g., Fiction, Science, History) is borrowed the most.

SELECT
    b.Category,
    COUNT(*) AS TotalBorrowed
FROM IssuedBooks ib
JOIN Books b ON ib.BookID = b.BookID
GROUP BY b.Category
ORDER BY TotalBorrowed DESC;

-- Write a DELETE or UPDATE statement to remove student records who haven't borrowed a book in over 3 years (Inactive accounts).

SELECT s.StudentID, s.StudentName
FROM Students s
LEFT JOIN IssuedBooks ib ON s.StudentID = ib.StudentID
GROUP BY s.StudentID, s.StudentName
HAVING MAX(ib.IssueDate) < CURDATE() - INTERVAL 3 YEAR
OR MAX(ib.IssueDate) IS NULL;

DELETE FROM Students
WHERE StudentID IN (
    SELECT StudentID
    FROM (
        SELECT s.StudentID
        FROM Students s
        LEFT JOIN IssuedBooks ib ON s.StudentID = ib.StudentID
        GROUP BY s.StudentID
        HAVING MAX(ib.IssueDate) < CURDATE() - INTERVAL 3 YEAR
        OR MAX(ib.IssueDate) IS NULL
    ) AS InactiveStudents
);

