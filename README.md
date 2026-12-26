# SQL Final Project – Student Course Enrollment Management System

## 📌 Project Overview

The **Student Course Enrollment Management System** is a database management project developed using **MySQL**. The main purpose of this project is to manage student information, department details, course records, instructor information, and student course enrollments efficiently.

This project demonstrates fundamental and intermediate SQL concepts, including database creation, table relationships, CRUD operations, filtering, aggregate functions, joins, subqueries, string functions, date functions, window functions, and conditional statements.

The project is designed to understand how relational databases work and how SQL queries can be used to retrieve, manage, and analyze structured data.

---

## 🎯 Project Objectives

The main objectives of this project are:

- To understand relational database management using MySQL.
- To create and manage multiple related database tables.
- To implement Primary Keys and Foreign Keys.
- To perform CRUD operations on different tables.
- To retrieve student records using SQL conditions.
- To understand relationships between students, courses, departments, and instructors.
- To perform data analysis using aggregate functions.
- To implement INNER JOIN and LEFT JOIN operations.
- To understand and apply subqueries.
- To extract information using date and string functions.
- To calculate running totals using window functions.
- To classify student records using conditional statements.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management |
| SQL | Database Query Language |
| MySQL Online Compiler | Writing and Executing SQL Queries |

---

## 🗂️ Database Information

**Database Name:** Student Course Enrollment Management System

The database contains five main tables:

1. Student
2. Deparments
3. Courses
4. Instructors
5. Enrollments

### 1. Student Table

The Student table stores personal and academic information about students.

| Column Name | Data Type | Description |
|---|---|---|
| StudentID | INT | Unique Student ID (Primary Key) |
| FirstName | VARCHAR(50) | Student's First Name |
| LastName | VARCHAR(50) | Student's Last Name |
| Email | VARCHAR(50) | Student Email Address |
| BirthDate | DATE | Student Date of Birth |
| EnrollmentDate | DATE | Student Enrollment Date |

### 2. Deparments Table

The Deparments table stores information about academic departments.

| Column Name | Data Type | Description |
|---|---|---|
| DepartmentID | INT | Unique Department ID (Primary Key) |
| DeparmentName | VARCHAR(50) | Department Name |

**Departments included:**
- Computer Science
- Mathematics
- Information Technology
- Physics

### 3. Courses Table

The Courses table stores course information and connects courses with their respective departments.

| Column Name | Data Type | Description |
|---|---|---|
| CourseID | INT | Unique Course ID (Primary Key) |
| CourseName | VARCHAR(50) | Course Name |
| DepartmentID | INT | Department Reference (Foreign Key) |
| Credits | INT | Course Credit Value |

**Courses included:**
- Introduction to SQL
- Data Structures
- Python Programming
- Database Management
- Calculus
- Linear Algebra
- Web Development
- Statistics

### 4. Instructors Table

The Instructors table stores instructor details, department references, and salary information.

| Column Name | Data Type | Description |
|---|---|---|
| InstructorId | INT | Unique Instructor ID (Primary Key) |
| FirstName | VARCHAR(50) | Instructor First Name |
| LastName | VARCHAR(50) | Instructor Last Name |
| Email | VARCHAR(50) | Instructor Email |
| DepartmentID | INT | Department Reference (Foreign Key) |
| Salary | DECIMAL(10,2) | Instructor Salary |

### 5. Enrollments Table

The Enrollments table connects students with their selected courses.

| Column Name | Data Type | Description |
|---|---|---|
| EnrollmentID | INT | Unique Enrollment ID (Primary Key) |
| StudentID | INT | Student Reference (Foreign Key) |
| CourseID | INT | Course Reference (Foreign Key) |
| EnrollmentDate | DATE | Course Enrollment Date |

---

## 🔗 Database Relationships

The database uses Primary Keys and Foreign Keys to establish relationships between tables.

### Relationships

- Student → Enrollments: One student can have multiple enrollment records.
- Courses → Enrollments: One course can have multiple enrollment records.
- Deparments → Courses: One department can offer multiple courses.
- Deparments → Instructors: One department can have multiple instructors.

### ER Diagram

```mermaid
erDiagram
    Student ||--o{ Enrollments : enrolls
    Courses ||--o{ Enrollments : contains
    Deparments ||--o{ Courses : offers
    Deparments ||--o{ Instructors : employs

    Student {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }

    Deparments {
        int DepartmentID PK
        varchar DeparmentName
    }

    Courses {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }

    Instructors {
        int InstructorId PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }

    Enrollments {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

---

## 📊 Project Data Overview

The project uses sample records for practical SQL operations.

| Table | Number of Records |
|---|---:|
| Student | 10 |
| Deparments | 4 |
| Courses | 8 |
| Instructors | 5 |
| Enrollments | 24 |

**Note:** Instructor salary and other records are sample data used for learning and practicing SQL operations.

---

# 📝 SQL Queries and Explanations

The project contains 16 SQL questions covering different database operations and concepts.

## Question 1: CRUD Operations

**Objective:** Perform Create, Read, Update, and Delete operations on all five tables.

CRUD stands for:

- **Create:** Insert new records into a table.
- **Read:** Retrieve existing records.
- **Update:** Modify existing records.
- **Delete:** Remove records from a table.

Operations performed:
- Insert new Student records.
- Update Student FirstName.
- Delete Student records.
- Insert, update, delete, and retrieve records from Deparments.
- Perform CRUD operations on Courses.
- Perform CRUD operations on Instructors.
- Perform CRUD operations on Enrollments.

**SQL Concepts:** INSERT, UPDATE, DELETE, SELECT.

## Question 2: Retrieve Students Enrolled After 2022

**Objective:** Retrieve all students whose enrollment year is greater than 2022.

**SQL Concepts:**
- SELECT
- WHERE
- YEAR()

The YEAR() function extracts the year from the EnrollmentDate column.

## Question 3: Retrieve Mathematics Department Courses

**Objective:** Retrieve courses offered by the Mathematics department and display a maximum of five records.

**SQL Concepts:**
- INNER JOIN
- WHERE
- LIMIT

The query connects Courses and Deparments tables using DepartmentID.

## Question 4: Count Students Enrolled in Each Course

**Objective:** Count the number of students enrolled in each course and display courses having more than five enrollments.

**SQL Concepts:**
- COUNT()
- GROUP BY
- HAVING

GROUP BY groups records according to CourseID, while HAVING filters grouped results.

## Question 5: Students Enrolled in Both Courses

**Objective:** Find students enrolled in both Introduction to SQL and Data Structures.

**SQL Concepts:**
- INNER JOIN
- IN
- GROUP BY
- HAVING
- COUNT(DISTINCT)

The query checks whether students are enrolled in both specified courses.

## Question 6: Students Enrolled in Either Course

**Objective:** Retrieve students enrolled in either Introduction to SQL or Data Structures.

**SQL Concepts:**
- INNER JOIN
- IN
- DISTINCT

DISTINCT removes duplicate student records from the result.

## Question 7: Calculate Average Course Credits

**Objective:** Calculate the average credit value of all courses.

**SQL Concepts:**
- AVG()

The AVG() function calculates the average of numeric values in the Credits column.

## Question 8: Maximum Instructor Salary

**Objective:** Find the maximum instructor salary in the Computer Science department.

**SQL Concepts:**
- MAX()
- INNER JOIN
- WHERE

The query connects Instructors and Deparments tables and retrieves the highest salary for Computer Science.

## Question 9: Count Students in Each Department

**Objective:** Calculate the number of distinct students enrolled in courses offered by each department.

**SQL Concepts:**
- COUNT(DISTINCT)
- INNER JOIN
- GROUP BY

The query connects Deparments, Courses, and Enrollments tables to calculate department-wise student counts.

## Question 10: INNER JOIN

**Objective:** Retrieve student IDs, student first names, and corresponding course names.

**SQL Concepts:**
- INNER JOIN

INNER JOIN returns matching records from the connected tables.

## Question 11: LEFT JOIN

**Objective:** Retrieve all students and their corresponding course names, including students who do not have any enrollment.

**SQL Concepts:**
- LEFT JOIN

LEFT JOIN returns all records from the left table and matching records from the right table. If no matching enrollment exists, course information will be NULL.

## Question 12: Subquery

**Objective:** Retrieve students enrolled in courses having more than ten students.

**SQL Concepts:**
- Subquery
- IN
- GROUP BY
- HAVING
- COUNT()

The inner query identifies courses having more than ten enrollments. The outer query retrieves students enrolled in those courses.

With the current sample data, no course has more than ten enrollments, so the expected result is an empty set.

## Question 13: Extract Year from EnrollmentDate

**Objective:** Extract the year from the EnrollmentDate column.

**SQL Concepts:**
- YEAR()

The YEAR() function extracts only the year from a date value.

## Question 14: Concatenate Instructor Names

**Objective:** Combine instructor first names and last names into a single FullName column.

**SQL Concepts:**
- CONCAT()

The CONCAT() function joins multiple strings into one string.

## Question 15: Running Total of Students Enrolled

**Objective:** Calculate the running total of student enrollments in EnrollmentID order.

**SQL Concepts:**
- Window Function
- COUNT()
- OVER()
- ORDER BY

The window function calculates a cumulative count without grouping the individual enrollment records into a single row.

## Question 16: Senior or Junior Classification

**Objective:** Classify students as Senior or Junior based on their EnrollmentDate.

**Conditions:**
- More than four years old enrollment → Senior
- Four years or less → Junior

**SQL Concepts:**
- CASE
- WHEN
- THEN
- ELSE
- DATE_SUB()
- CURDATE()

The CASE statement checks the enrollment date and assigns the appropriate student status.

---

# 🧠 SQL Concepts Covered

This project covers the following SQL concepts:

| No. | SQL Concept | Purpose |
|---:|---|---|
| 1 | CREATE TABLE | Create database tables |
| 2 | INSERT INTO | Insert records |
| 3 | UPDATE | Modify records |
| 4 | DELETE | Delete records |
| 5 | SELECT | Retrieve records |
| 6 | WHERE | Filter records |
| 7 | YEAR() | Extract year |
| 8 | INNER JOIN | Retrieve matching records |
| 9 | LEFT JOIN | Retrieve all left-side records |
| 10 | GROUP BY | Group records |
| 11 | HAVING | Filter grouped records |
| 12 | COUNT() | Count records |
| 13 | AVG() | Calculate average |
| 14 | MAX() | Find maximum value |
| 15 | DISTINCT | Remove duplicate values |
| 16 | IN | Match multiple values |
| 17 | LIMIT | Restrict result rows |
| 18 | Subquery | Execute nested queries |
| 19 | CONCAT() | Combine strings |
| 20 | Window Functions | Calculate running totals |
| 21 | OVER() | Define window calculations |
| 22 | CASE | Apply conditional logic |
| 23 | DATE_SUB() | Subtract an interval from a date |
| 24 | CURDATE() | Get current date |

---

## 📈 Expected Learning Outcomes

After completing this project, the following skills can be developed:

- Understanding relational database structure.
- Creating tables with appropriate data types.
- Managing data using CRUD operations.
- Understanding Primary Key and Foreign Key relationships.
- Writing SQL queries for data retrieval.
- Combining data from multiple tables.
- Performing calculations using aggregate functions.
- Filtering grouped and individual records.
- Working with nested queries.
- Extracting and manipulating date values.
- Combining text values using string functions.
- Applying window functions for cumulative calculations.
- Using conditional logic for data classification.

---

## 🚀 How to Run This Project

Follow these steps to execute the project:

1. Open MySQL or a MySQL-compatible online compiler.
2. Create the five database tables.
3. Insert the sample records into all tables.
4. Execute the CRUD operations.
5. Run the 16 SQL queries one by one.
6. Check the output of each query.
7. Verify the results against the expected conditions.

**Important:** Execute the CREATE TABLE and INSERT statements only once unless you have reset or recreated the database.

---
---

## 👩‍💻 Author

**Name:** Drashti Vadukul

**Education:** Bachelor of Computer Applications (BCA)

**Semester:** 5th Semester

**Course:** AI, ML & Data Science

**Skills Practiced:**
- MySQL
- SQL Queries
- Database Management
- Data Analysis Fundamentals

---

## 🎓 Conclusion

The Student Course Enrollment Management System is a practical SQL project that demonstrates how relational databases can be designed and managed using MySQL.

Through this project, different SQL operations and concepts have been applied to create tables, insert records, manage relationships, retrieve information, perform calculations, and analyze enrollment data.

This project provides a foundation for developing stronger database management and data analysis skills.

---

**Project Status:** Completed

**Database:** MySQL

**Project Type:** SQL Database Management Project

**Author:** Drashti Vadukul
