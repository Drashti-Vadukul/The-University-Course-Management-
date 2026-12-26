CREATE database FinalDB;
Use FinalDB;

-- 1
create table Student(
  StudentID int primary key,
  FirstName varchar (50),
  LastName varchar (50),
  Email varchar (50),
  BirthDate date,
  EnrollmentDate date
);

-- 2
create table Deparments(
  DepartmentID int primary key,
  DeparmentName varchar (50)
);

-- 3
create table Courses(
  CourseID int primary key,
  CourseName varchar (50),
  DepartmentID int,
  Credits int,
  foreign key(DepartmentID)
  references Deparments(DepartmentID)
);

-- 4
create table Instructors(
  InstructorId int primary key,
  FirstName varchar (50),
  LastName varchar (50),
  Email varchar (50),
  DepartmentID int,
  Salary DECIMAL(10,2),
  foreign key(DepartmentID) 
  references Deparments(DepartmentID)
);

-- 5
create table Enrollments(
  EnrollmentID int primary key,
  StudentID int,
  CourseID int,
  EnrollmentDate date,
  foreign key (StudentID)
  references Student(StudentID),
  foreign key(CourseID)
  references Courses(CourseID)
);

-- insert Records in all tables

INSERT INTO Student VALUES
(1, 'Aarav', 'Trivedi', 'aarav@gmail.com', '2002-05-15', '2021-06-10'),
(2, 'Kiara', 'Vyas', 'kiara@gmail.com', '2003-08-20', '2022-07-15'),
(3, 'Devansh', 'Parmar', 'devansh@gmail.com', '2001-03-12', '2020-06-20'),
(4, 'Aadhya', 'Chauhan', 'aadhya@gmail.com', '2004-11-25', '2023-07-10'),
(5, 'Reyansh', 'Solanki', 'reyansh@gmail.com', '2002-01-18', '2021-08-05'),
(6, 'Myra', 'Gohil', 'myra@gmail.com', '2003-09-14', '2022-06-12'),
(7, 'Ishaan', 'Rathod', 'ishaan@gmail.com', '2001-12-30', '2020-07-18'),
(8, 'Anvika', 'Prajapati', 'anvika@gmail.com', '2004-04-22', '2023-08-01'),
(9, 'Vihaan', 'Desai', 'vihaan@gmail.com', '2002-02-10', '2021-06-25'),
(10, 'Saanvi', 'Brahmbhatt', 'saanvi@gmail.com', '2003-06-16', '2022-08-10');

INSERT INTO Deparments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Information Technology'),
(4, 'Physics');


INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 1, 4),
(103, 'Python Programming', 1, 3),
(104, 'Database Management', 3, 4),
(105, 'Calculus', 2, 3),
(106, 'Linear Algebra', 2, 4),
(107, 'Web Development', 3, 3),
(108, 'Statistics', 2, 3);


INSERT INTO Instructors VALUES
(1, 'Nirav', 'Shah', 'nirav@gmail.com', 1, 65000),
(2, 'Mitali', 'Joshi', 'mitali@gmail.com', 1, 75000),
(3, 'Harshil', 'Mehta', 'harshil@gmail.com', 2, 55000),
(4, 'Krupa', 'Patel', 'krupa@gmail.com', 3, 60000),
(5, 'Yashvi', 'Thakkar', 'yashvi@gmail.com', 4, 50000);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2021-07-01'),
(2, 2, 101, '2022-08-01'),
(3, 3, 101, '2020-07-01'),
(4, 4, 102, '2023-08-01'),
(5, 5, 102, '2021-08-10'),
(6, 6, 102, '2022-07-15'),
(7, 7, 103, '2020-08-01'),
(8, 8, 103, '2023-08-10'),
(9, 9, 104, '2021-07-20'),
(10, 10, 104, '2022-08-15'),
(11, 1, 102, '2021-07-05'),
(12, 2, 103, '2022-08-05'),
(13, 3, 104, '2020-07-10'),
(14, 5, 101, '2021-08-15'),
(15, 6, 101, '2022-07-20'),
(16, 7, 101, '2020-08-05'),
(17, 9, 101, '2021-07-25'),
(18, 10, 101, '2022-08-20'),
(19, 4, 105, '2023-08-15'),
(20, 8, 106, '2023-08-20'),
(21, 1, 105, '2021-07-10'),
(22, 2, 106, '2022-08-10'),
(23, 3, 107, '2020-07-15'),
(24, 5, 108, '2021-08-20');

-- 1 Query 
-- Student table CRUD OP
INSERT INTO Student VALUES(11, 'Drashti', 'Vadukul', 'Dasu@gmail.com', '2002-07-15', '2021-05-10');
update Student set FirstName = "Dasu" where StudentID = 11;
delete from Student where StudentID = 11;
select * from Student;

-- Deparments table CRUD OP
INSERT INTO Deparments VALUES(5, 'Sales');
update Deparments set DeparmentName = "IT" where DepartmentID = 5;
delete from Deparments where DepartmentID = 5;
select * from Deparments;

-- Courses table CRUD OP
INSERT INTO Courses VALUES(110, 'AI/Ml', 3, 1);
update Courses set CourseName = "Data Science" where CourseID = 110;
delete from Courses where CourseID = 110;
select * from Courses;

-- Instructors table CRUD OP
INSERT INTO Instructors VALUES(6, 'Nandish', 'Vadukul', 'nandish@gmail.com', 3,25000);
update Instructors set FirstName = "kavya" where InstructorId = 6;
delete from Instructors where InstructorId = 6;
select * from Instructors;

-- Enrollments table CRUD OP
INSERT INTO Enrollments VALUES(25, 1, 104, '2021-06-01');
update Enrollments set CourseID = 102 where EnrollmentID = 25;
delete from Enrollments where EnrollmentID = 25;
select * from Enrollments;

-- 2 Query
select * from Student
where year(EnrollmentDate)>2022;

-- 3 Query
select Courses.CourseName ,Deparments.DeparmentName
from Courses
inner join Deparments
on Deparments.DepartmentID = Courses.DepartmentID
where Deparments.DeparmentName = "Mathematics"
limit 5;

-- 4 Query
select CourseID, count(StudentID) as TotalStudents
from Enrollments
group by CourseID
having Count(StudentID) > 5;

-- 5 Query
select Student.StudentID,Student.FirstName,Student.LastName
from Student
inner join Enrollments
on Student.StudentID = Enrollments.StudentID
inner join Courses
on Enrollments.CourseID = Courses.CourseID
where Courses.CourseName in ("Introduction to SQL","Data Structures")
group by Student.StudentID,Student.FirstName,Student.LastName
having count(distinct CourseName) = 2;

-- 6 Query
select distinct Student.StudentID,Student.FirstName,Student.LastName
from Student
inner join Enrollments
on Student.StudentID = Enrollments.StudentID
inner join Courses
on Enrollments.CourseID = Courses.CourseID
where Courses.CourseName in ("Introduction to SQL","Data Structures");

-- 7 Query
select avg(Credits) as AvaregeCredits
from Courses;

-- 8 Query
select max(Salary) as MaximumSalary
from Instructors
inner join Deparments
on Instructors.DepartmentID = Deparments.DepartmentID
where Deparments.DeparmentName = ("Computer Science");

-- 9 Query
select Deparments.DeparmentName,
count(distinct Enrollments.StudentID) as TotalStudents
from Deparments
inner join Courses
on Deparments.DepartmentID = Courses.DepartmentID
inner join Enrollments
on Courses.CourseID = Enrollments.CourseID
group by Deparments.DepartmentID, Deparments.DeparmentName;

-- 10 Query
select Student.StudentID,Student.FirstName,Courses.CourseName
from Student
inner join Enrollments
on Enrollments.StudentID = Student.StudentID
inner join Courses
on Courses.CourseID = Enrollments.CourseID;

-- 11 Query
SELECT Student.StudentID, Student.FirstName, Courses.CourseName
FROM Student
LEFT JOIN Enrollments
ON Student.StudentID = Enrollments.StudentID
LEFT JOIN Courses
ON Enrollments.CourseID = Courses.CourseID;

-- 12 Query
SELECT Student.FirstName, Courses.CourseName
FROM Student
INNER JOIN Enrollments ON Student.StudentID = Enrollments.StudentID
INNER JOIN Courses ON Enrollments.CourseID = Courses.CourseID
WHERE Courses.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13 Query
SELECT StudentID, EnrollmentDate, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;

-- 14 Query
SELECT InstructorId, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- 15 Query
SELECT EnrollmentID, StudentID, CourseID, COUNT(StudentID) OVER (ORDER BY EnrollmentID) AS RunningTotal
FROM Enrollments;

-- 16 Query
SELECT StudentID, FirstName, EnrollmentDate,
CASE
    WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
    ELSE 'Junior'
END AS StudentStatus
FROM Student;




















