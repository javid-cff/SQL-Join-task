create database UniversityDB
use UniversityDB

create table Faculties(
	FacultyID int primary key identity(1,1),
	FacultyName varchar(100) not null,
	DeanName varchar(100)
)

create table Students(
	StudentID int primary key identity(1,1),
	FirstName varchar(50) not null,
	LastName varchar(50) not null,
	FacultyID int foreign key references Faculties(FacultyID),
	EnrollmentYear int
)

create table Courses(
	CourseID int primary key identity(1,1),
	CourseName varchar(100) NOT NULL,
	Credits int,
	FacultyID int Foreign key references Faculties(FacultyID)
)

create table Grades(
	GradeID int primary key identity(1,1),
	StudentID int foreign key references Students(StudentID),
	CourseID int foreign key references Courses(CourseID),
	Grade decimal(4,2) check(Grade >= 0),
	Semestr varchar(20)
)

insert into Faculties
values
('Komputer Elmleri','Rauf Məmmədov'),
('Riyaziyyat','Elvin Həsənli'),
('Fizika','Murad Abbasov'),
('Kimya muhendisliyi','Kənan Əliyev')

insert into Students
values
('Emin', 'Selimov', 1, 2022),
('Nihat', 'Rasulov', 2, 2023),
('Samir', 'Velizade', 3, 2021),
('Leman', 'Iskenderova', 4, 2024),
('Zaur', 'Quliyev', null, 2020),
('Nigar', 'Taghizade', 3, 2023)

insert into Courses
values
('Programming Fundamentals', 6, 1),
('Database Systems', 5, 1),
('Calculus I', 5, 2),
('Classical Mechanics', 5, 3),
('Organic Chemistry', 5, 4)

insert into Courses
values
('Alkans', 8, 4)

INSERT INTO Grades
VALUES
(1, 1, 88.00, 'Fall 2023'),
(1, 2, 91.50, 'Fall 2023'),
(2, 3, 75.25, 'Fall 2023'),
(2, 4, 82.00, 'Spring 2024'),
(3, 4, 67.50, 'Fall 2022'),
(4, 3, null, 'Fall 2021'),
(5, 1, 70.00, 'Spring 2023'),
(6, 5, 89.75, 'Fall 2024')



select * from Grades
where grade > 80

select * from Students
where EnrollmentYear = 2022 and FacultyID = 1

select Students.FirstName+' '+Students.LastName as 'FullName', Courses.CourseName, Grades.Grade, Faculties.FacultyName from Students
JOIN Faculties
ON Students.FacultyID=Faculties.FacultyID
JOIN Grades
ON Students.StudentID=Grades.StudentID
JOIN Courses
ON Grades.CourseID=Courses.CourseID
order by FullName


select Courses.CourseName, Students.FirstName+' '+Students.LastName as 'FullName', Grades.Grade from Courses
FULL JOIN Grades
ON Courses.CourseID=Grades.CourseID
FULL JOIN Students
ON Grades.StudentID=Students.StudentID
order by CourseName