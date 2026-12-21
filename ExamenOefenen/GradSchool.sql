CREATE DATABASE GradSchool
GO
USE GradSchool
GO
CREATE TABLE Students
(studentId		INT IDENTITY NOT NULL PRIMARY KEY,
 firstname		NVARCHAR(30),
 lastname		NVARCHAR(30),
 dateOfBirth	DATE,
 gender			CHAR(1),
 paid			INT DEFAULT 0
)
    GO
CREATE TABLE Courses
(courseId		INT IDENTITY NOT NULL PRIMARY KEY,
 courseName		NVARCHAR(30),
 fee			INT
)
    GO
CREATE TABLE StudentsCourses
(studentId	INT NOT NULL,
 courseId	INT NOT NULL,
 CONSTRAINT pk_StudentsCourses PRIMARY KEY(studentId, courseId),
 CONSTRAINT fk_StudentsCourses_studentId FOREIGN KEY(studentId) REFERENCES Students(studentId),
 CONSTRAINT fk_StudentsCourses_courseId FOREIGN KEY(courseId) REFERENCES Courses(courseId)
)
    GO
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Francois','Bemelmans','1985-04-28','M',250)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Veerle','Van Maele','1987-07-06','V',50)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Karel','Govaert','1985-05-07','M',0)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Luc','Janssens','1988-12-10','M',50)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Leen','Verstraete','1988-12-09','V',120)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Jos','Van Den Berg','1985-08-23','M',150)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Diane','Hanssen','1986-05-12','V',50)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Bart','Baertmans','1990-11-03','M',50)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Carol','Mestdagh','1989-01-07','V',100)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Lucie','Jaspaert','1989-05-22','V',120)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Koen','Mortelgems','1990-04-04','M',100)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Marie','Van Maele','1988-10-26','V',0)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Marc','Vandoorne', NULL,'M',0)
INSERT INTO Students(firstname, lastname, dateOfBirth, gender, paid) VALUES ('Lieve','Van Maele','1986-11-24','V',0)
GO
INSERT INTO Courses(courseName, fee) VALUES ('C#',50)
INSERT INTO Courses(courseName, fee) VALUES ('SQL',100)
INSERT INTO Courses(courseName, fee) VALUES ('Java',70)
INSERT INTO Courses(courseName, fee) VALUES ('Excel',70)
INSERT INTO Courses(courseName, fee) VALUES ('MS SQL Server',100)
GO
INSERT INTO StudentsCourses(studentId, courseId) VALUES (1,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (1,2)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (1,3)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (1,4)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (2,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (4,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (5,2)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (5,3)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (6,3)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (6,4)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (7,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (8,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (9,2)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (10,2)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (10,4)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (11,2)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (12,1)
INSERT INTO StudentsCourses(studentId, courseId) VALUES (12,2)
GO


