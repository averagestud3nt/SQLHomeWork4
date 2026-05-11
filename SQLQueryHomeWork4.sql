-- USE master

USE Homeworkd


CREATE TABLE Students 
(
	Id INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(50),
	Age INT NOT NULL,
	Credits INT NOT NULL,
)

CREATE TABLE Courses
(
	Id INT PRIMARY KEY IDENTITY,
	[Name] NVARCHAR(50),
)

CREATE TABLE StudentCourses
(
	StudentId INT,
	CourseId INT,
	AverageGrade INT NOT NULl,
	CONSTRAINT PK_Students_Courses PRIMARY KEY (StudentId,CourseId),
	FOREIGN KEY (StudentId) REFERENCES Students(Id),
	FOREIGN KEY (CourseId) REFERENCES Courses(Id)
)

INSERT INTO Students ([Name], Age, Credits) VALUES
('Maude', 16, 70),
('Marija', 17, 100),
('Morvarid', 15, 90),
('Thumbelina', 19, 90),
('Ovidius', 18, 100),
('Meztli', 20, 80),
('Zafar', 15, 60)

INSERT INTO Courses ([Name]) VALUES
('Chemistry'),
('Math'),
('Geometry'),
('Art')

INSERT INTO StudentCourses (StudentId, CourseId, AverageGrade) VALUES
(1, 1, 98),
(2, 1, 58),
(3, 1, 76),
(4, 2, 97),
(5, 2, 73),
(6, 3, 80),
(7, 3, 73),
(1, 3, 51),
(2, 2, 73),
(6, 1, 90),
(5, 3, 78),
(4, 1, 52)


SELECT * FROM Students
SELECT * FROM Courses

-- # 1
SELECT AVG(Age) FROM Students
-- # 2
SELECT Courses.[Name], COUNT(Students.[Name]) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
LEFT JOIN Students ON StudentCourses.StudentId = Students.Id
GROUP BY Courses.[Name]
-- # 3
SELECT Courses.[Name], MAX(AverageGrade) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
GROUP BY Courses.[Name]
-- # 4
SELECT SUM(Credits) FROM Students
-- # 5
SELECT [Name], AVG(AverageGrade) FROM Students
JOIN StudentCourses ON StudentCourses.StudentId = Students.Id
WHERE AverageGrade > 90
GROUP BY [Name]
-- # 6
SELECT Courses.[Name], COUNT(Students.[Name]) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
LEFT JOIN Students ON StudentCourses.StudentId = Students.Id
GROUP BY Courses.[Name]
HAVING COUNT(Students.[Name]) = 0
-- # 7
SELECT Courses.[Name], COUNT(Students.[Name]) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
LEFT JOIN Students ON StudentCourses.StudentId = Students.Id
WHERE AverageGrade > 80
GROUP BY Courses.[Name]
-- # 8
SELECT [Name], Age FROM Students
WHERE Age = (SELECT MAX(Age) FROM Students)
-- # 9
SELECT Courses.[Name], SUM(AverageGrade) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
LEFT JOIN Students ON StudentCourses.StudentId = Students.Id
GROUP BY Courses.[Name]
HAVING SUM(AverageGrade) > 300
-- # 10
SELECT Courses.[Name], AVG(AverageGrade) FROM Courses
LEFT JOIN StudentCourses ON StudentCourses.CourseId = Courses.Id
LEFT JOIN Students ON StudentCourses.StudentId = Students.Id
GROUP BY Courses.[Name]
HAVING AVG(AverageGrade) < 80