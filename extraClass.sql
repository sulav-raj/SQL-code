CREATE TABLE Student(
StudentID INT PRIMARY KEY,
FullName VARCHAR(50) NOT NULL,
Email VARCHAR(255) UNIQUE,
DOB DATE,
Gender VARCHAR(50) 
);

CREATE TABLE Course(
CourseId INT PRIMARY KEY,
CourseName VARCHAR(50) NOT NULL,
CreditHours INT DEFAULT 3
);

CREATE TABLE Enrollment(
EnrolmentID INT PRIMARY KEY,
StudentID INT,
CourseID INT,
EnrollDate DATE
FOREIGN KEY (StudentID) REFERENCES Student (StudentID),
FOREIGN KEY (CourseID) REFERENCES Course (CourseID),
);

INSERT INTO Student VALUES
(1, 'Sulav Raj Shrestha', 'sulavraj@gmail.com', '2005-11-21', 'Male'),
(2, 'Krish Shrestha', 'Krish@gmail.com', '2005-12-22', 'Male'),
(3, 'Anubhav Dahal', 'anubhav@gmail.com', '2005-05-11', 'Male'),
(4, 'Grishma Adhikari', 'grishma@gmail.com', '2006-14-18', 'Female'),
(5, 'Nimisha Chapagain', 'nimisha@gmail.com', '2006-09-14', 'Female');

INSERT INTO Course VALUES
(101, 'DBMS', 3),
(102, 'IT', 3),
(103, 'STATS', 3);

INSERT INTO Enrollment VALUES
(1, 1, 101, '2024-02-11'),
(2, 2, 102, '2024-03-12'),
(3, 1, 102, '2024-02-15');

UPDATE Student SET Email='anubhav12@gmail.com' WHERE StudentID = 3;

DELETE Enrollment WHERE CourseID = 2;

SELECT s.FullName, c.CourseName, e.EnrollDate FROM Student s
join Enrollment e on s.StudentID = e.StudentID
join Course c on e.CourseID = c.CourseId;

SELECT s.FullName, c.CourseName FROM Student s
left join Enrollment e on s.StudentID = e.StudentID
left join Course c on e.CourseID = c.CourseId;

SELECT c.CourseName FROM Course c 
left join Enrollment e on c.CourseId = e.CourseID
WHERE e.CourseID IS NULL;

SELECT c.CourseName, 
COUNT (e.StudentID) AS TotalStudents FROM Course c
left join Enrollment e on c.CourseId = e.CourseID
GROUP BY c.CourseName;

SELECT * FROM Student WHERE DOB > '2002-12-31';

SELECT * FROM Student WHERE FullName LIKE 'A%';

SELECT * FROM Course WHERE CreditHours >=3;

SELECT StudentID FROM Enrollment GROUP BY StudentID
HAVING COUNT(CourseID) > 1;

SELECT MAX(EnrollDate) AS LatestEnrollDate FROM Enrollment;

