 <div align="center">

# 🎓 University Course Management System – Advanced SQL Project

### University Database Management & Academic Data Analysis Using MySQL

An advanced SQL database project developed using **MySQL**. This project demonstrates university database management, student enrollment, course management, instructor records, departmental information, and academic data analysis using SQL queries.

<p>
  <img src="https://img.shields.io/badge/SQL-Advanced-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/Database-Relational-2E8B57?style=flat-square">
  <img src="https://img.shields.io/badge/Project-University%20Management-orange?style=flat-square">
</p>

**Create → Insert → Update → Delete → Join → Analyze → Report**

</div>

---

## 📌 Project Overview

**University Course Management System** is an advanced SQL database project developed using MySQL. It focuses on managing university-related information, including students, departments, courses, instructors, and student enrollments.

The project consists of five relational database tables:

1. **Departments** – Stores university department information.
2. **Students** – Stores student personal details, enrollment dates, and study years.
3. **Courses** – Stores course names, department assignments, and credit information.
4. **Instructors** – Stores instructor details, department assignments, and salaries.
5. **Enrollments** – Maintains relationships between students and their enrolled courses.

The project demonstrates practical SQL concepts, including database creation, table relationships, CRUD operations, Joins, Subqueries, Aggregate Functions, Date Functions, String Functions, Window Functions, and CASE Expressions.

## ✨ Features

| No. | Feature | Description |
|:---:|---|---|
| 1 | Database Creation | Create and select the University Course Management database |
| 2 | Department Management | Store and manage university departments |
| 3 | Student Management | Maintain student personal and academic information |
| 4 | Course Management | Manage courses and credit information |
| 5 | Instructor Management | Maintain instructor information and salaries |
| 6 | Enrollment Management | Connect students with their selected courses |
| 7 | Primary Keys | Uniquely identify database records |
| 8 | Foreign Keys | Establish relationships between tables |
| 9 | UNIQUE Constraint | Prevent duplicate student and instructor emails and course enrollments |
| 10 | INSERT Operations | Add new departments, students, courses, instructors, and enrollments |
| 11 | UPDATE Operations | Modify existing database records |
| 12 | DELETE Operations | Remove selected database records |
| 13 | INNER JOIN | Retrieve matching student and course information |
| 14 | LEFT JOIN | Retrieve all students and their course information |
| 15 | Subqueries | Retrieve students and instructors based on specific conditions |
| 16 | Aggregate Functions | Perform COUNT, SUM, AVG, MAX, and MIN calculations |
| 17 | GROUP BY & HAVING | Group records and filter aggregated results |
| 18 | Date Functions | Extract enrollment years and calculate student ages |
| 19 | String Functions | Perform CONCAT, UPPER, LOWER, and LENGTH operations |
| 20 | Window Functions | Calculate running totals using SUM() OVER() |
| 21 | DENSE_RANK() | Rank courses based on student enrollment |
| 22 | CASE Expressions | Categorize students and courses using conditional logic |
| 23 | Sorting & Filtering | Use ORDER BY, WHERE, BETWEEN, LIKE, and LIMIT |

## 🧰 Technologies Used

- **MySQL** – Relational database management system.
- **SQL** – Database creation, management, and advanced querying.
- **MySQL Workbench** – Writing and executing SQL queries.

## 📂 Project Structure

```text
📦 Project-3_University_Course_Management
│
├── 📂 assets
│   ├── 🖼️ Output-1.png
│   ├── 🖼️ Output-2.png
│   ├── 🖼️ Output-3.png
│   ├── 🖼️ Output-4.png
│   ├── 🖼️ Output-5.png
│   ├── 🖼️ Output-6.png
│   ├── 🖼️ Output-7.png
│   ├── 🖼️ Output-8.png
│   ├── 🖼️ Output-9.png
│   └── 🎥 Project Demonstration.mp4
│
├── 📄 University Course Management.sql
│
└── 📄 README.md
```

## 🚀 How to Run the Project

### 1. Install MySQL

Install MySQL Server and MySQL Workbench on your computer.

### 2. Open MySQL Workbench

Open MySQL Workbench and connect to your local MySQL server.

### 3. Open SQL File

Open the `University Course Management.sql` file in MySQL Workbench.

### 4. Execute SQL Queries

Execute the SQL statements in sequence to:

- Create the university database.
- Create all five database tables.
- Insert sample records.
- Perform INSERT, UPDATE, and DELETE operations.
- Execute SQL queries for data analysis.

### 5. Verify Database

Execute the following commands:

```sql
use university_course_management;

show tables;
```

To display all database records:

```sql
select * from departments;

select * from students;

select * from courses;

select * from instructors;

select * from enrollments;
```

## 🗂️ Database Tables

### 1. Departments Table

Stores university department information.

| Column | Data Type | Description |
|---|---|---|
| departmentid | INT | Primary Key, Auto Increment |
| departmentname | VARCHAR(100) | Department Name |

### 2. Students Table

Stores student personal and academic information.

| Column | Data Type | Description |
|---|---|---|
| studentid | INT | Primary Key, Auto Increment |
| firstname | VARCHAR(50) | Student First Name |
| lastname | VARCHAR(50) | Student Last Name |
| email | VARCHAR(100) | Unique Student Email |
| birthdate | DATE | Student Date of Birth |
| enrollmentdate | DATE | University Enrollment Date |
| study_year | INT | Current Study Year |

### 3. Courses Table

Stores university course information.

| Column | Data Type | Description |
|---|---|---|
| courseid | INT | Primary Key, Auto Increment |
| coursename | VARCHAR(100) | Course Name |
| departmentid | INT | Foreign Key |
| credits | INT | Course Credits |

### 4. Instructors Table

Stores instructor information and salary details.

| Column | Data Type | Description |
|---|---|---|
| instructorid | INT | Primary Key, Auto Increment |
| firstname | VARCHAR(50) | Instructor First Name |
| lastname | VARCHAR(50) | Instructor Last Name |
| email | VARCHAR(100) | Unique Instructor Email |
| departmentid | INT | Foreign Key |
| salary | DECIMAL(10,2) | Instructor Salary |

### 5. Enrollments Table

Maintains student and course enrollment information.

| Column | Data Type | Description |
|---|---|---|
| enrollmentid | INT | Primary Key, Auto Increment |
| studentid | INT | Foreign Key |
| courseid | INT | Foreign Key |
| enrollmentdate | DATE | Course Enrollment Date |

**Note:** The combination of `studentid` and `courseid` is unique, preventing a student from enrolling in the same course more than once.

## 🔗 Database Relationships

The project uses Primary Keys and Foreign Keys to establish relationships between five relational database tables.

```text
                 DEPARTMENTS
                      |
          +-----------+-----------+
          |                       |
          ▼                       ▼
       COURSES               INSTRUCTORS
          |
          |
          ▼
      ENROLLMENTS
          ▲
          |
          |
       STUDENTS
```

**Relationships:**

- One department can have multiple courses.
- One department can have multiple instructors.
- One student can enroll in multiple courses.
- One course can have multiple students.
- The Enrollments table connects Students and Courses.
- Foreign Keys maintain referential integrity between related tables.

## 💻 SQL Operations Performed

### 1. Database Creation

Create and select the university database.

```sql
create database university_course_management;

use university_course_management;
```

### 2. CRUD Operations

The project demonstrates Create, Read, Update, and Delete operations for database management.

**INSERT – Add New Records**

```sql
insert into departments (departmentname)
values ("Artificial Intelligence");
```

**UPDATE – Modify Existing Records**

```sql
update students
set study_year = 4
where studentid = 13;
```

**DELETE – Remove Records**

```sql
delete from enrollments
where enrollmentid = 33;
```

**SELECT – Retrieve Records**

```sql
select *
from students;
```

### 3. Joins

The project uses INNER JOIN and LEFT JOIN to retrieve related student, course, and department information.

**INNER JOIN**

```sql
select
s.firstname,
s.lastname,
c.coursename
from students s
inner join enrollments e
on s.studentid = e.studentid
inner join courses c
on e.courseid = c.courseid;
```

**LEFT JOIN**

```sql
select
s.firstname,
s.lastname,
c.coursename
from students s
left join enrollments e
on s.studentid = e.studentid
left join courses c
on e.courseid = c.courseid;
```

**Department and Course Information**

```sql
select
d.departmentname,
c.coursename
from departments d
left join courses c
on d.departmentid = c.departmentid;
```

### 4. Subqueries

The project uses nested SQL queries to retrieve records based on specific conditions.

**Students Enrolled in Popular Courses**

```sql
select *
from students
where studentid in (
    select studentid
    from enrollments
    where courseid in (
        select courseid
        from enrollments
        group by courseid
        having count(studentid) > 5
    )
);
```

**Instructors Earning Above Average Salary**

```sql
select *
from instructors
where salary > (
    select avg(salary)
    from instructors
);
```

### 5. Aggregate Functions

Aggregate functions perform calculations on database records.

| Function | Purpose |
|---|---|
| COUNT() | Count total records |
| SUM() | Calculate total values |
| AVG() | Calculate average values |
| MAX() | Find the highest value |
| MIN() | Find the lowest value |

**Total Students**

```sql
select count(*) as total_students
from students;
```

**Average Course Credits**

```sql
select avg(credits) as average_credits
from courses;
```

**Highest Instructor Salary**

```sql
select max(salary) as maximum_salary
from instructors;
```

**Lowest Instructor Salary**

```sql
select min(salary) as lowest_salary
from instructors;
```

### 6. GROUP BY and HAVING

Group related records and filter groups based on aggregate conditions.

**Courses with More Than Five Students**

```sql
select
courseid,
count(studentid) as total_students
from enrollments
group by courseid
having count(studentid) > 5;
```

**Department-Wise Student Count**

```sql
select
d.departmentname,
count(distinct e.studentid) as total_students
from departments d
join courses c
on d.departmentid = c.departmentid
join enrollments e
on c.courseid = e.courseid
group by d.departmentid, d.departmentname;
```

### 7. Date Functions

The project uses date functions to retrieve and calculate date-related information.

| Function | Purpose |
|---|---|
| YEAR() | Extract year from a date |
| CURDATE() | Retrieve current date |
| TIMESTAMPDIFF() | Calculate difference between dates |
| LENGTH() | Calculate string length |

**Extract Enrollment Year**

```sql
select
firstname,
lastname,
year(enrollmentdate) as enrollment_year
from students;
```

**Calculate Student Age**

```sql
select
firstname,
lastname,
timestampdiff(year, birthdate, curdate()) as age
from students;
```

### 8. String Functions

The project uses string functions to manipulate and transform text data.

| Function | Purpose |
|---|---|
| CONCAT() | Combine first name and last name |
| UPPER() | Convert text into uppercase |
| LOWER() | Convert text into lowercase |
| LENGTH() | Calculate string length |

**Concatenate Instructor Names**

```sql
select
concat(firstname, " ", lastname) as instructor_name
from instructors;
```

**Convert Names into Uppercase**

```sql
select
upper(firstname) as student_name
from students;
```

**Convert Names into Lowercase**

```sql
select
lower(firstname) as student_name
from students;
```

### 9. Window Functions

The project uses window functions to perform calculations across multiple rows without combining them into a single result.

**Running Total of Enrollments**

```sql
select
courseid,
count(*) as total_enrollments,
sum(count(*)) over (
    order by courseid
) as running_total
from enrollments
group by courseid;
```

**Rank Courses Based on Student Enrollment**

```sql
select
courseid,
count(studentid) as total_students,
dense_rank() over (
    order by count(studentid) desc
) as course_rank
from enrollments
group by courseid;
```

### 10. CASE Expressions

CASE expressions apply conditional logic to categorize database records.

**Student Classification**

```sql
select
firstname,
lastname,
study_year,
case
    when study_year >= 3 then "Senior"
    else "Junior"
end as student_category
from students;
```

**Course Credit Classification**

```sql
select
coursename,
credits,
case
    when credits >= 4 then "High Credits"
    when credits = 3 then "Medium Credits"
    else "Low Credits"
end as credit_category
from courses;
```

### 11. Sorting and Filtering

The project uses SQL conditions to retrieve specific records.

**Find Courses with Highest Credits**

```sql
select *
from courses
order by credits desc;
```

**Find Students with Names Starting with A**

```sql
select *
from students
where firstname like "A%";
```

**Find Courses with 3 to 4 Credits**

```sql
select *
from courses
where credits between 3 and 4;
```

**Find Students Without Enrollments**

```sql
select s.*
from students s
left join enrollments e
on s.studentid = e.studentid
where e.enrollmentid is null;
```

## 📷 Output Gallery

All project execution screenshots are available in the `assets` folder.

<div align="center">

| Output 1 | Output 2 |
|:---:|:---:|
| ![Output 1](assets/Output-1.png) | ![Output 2](assets/Output-2.png) |
| [View Output 1](assets/Output-1.png) | [View Output 2](assets/Output-2.png) |

| Output 3 | Output 4 |
|:---:|:---:|
| ![Output 3](assets/Output-3.png) | ![Output 4](assets/Output-4.png) |
| [View Output 3](assets/Output-3.png) | [View Output 4](assets/Output-4.png) |

| Output 5 | Output 6 |
|:---:|:---:|
| ![Output 5](assets/Output-5.png) | ![Output 6](assets/Output-6.png) |
| [View Output 5](assets/Output-5.png) | [View Output 6](assets/Output-6.png) |

| Output 7 | Output 8 |
|:---:|:---:|
| ![Output 7](assets/Output-7.png) | ![Output 8](assets/Output-8.png) |
| [View Output 7](assets/Output-7.png) | [View Output 8](assets/Output-8.png) |

| Output 9 |
|:---:|
| ![Output 9](assets/Output-9.png) |
| [View Output 9](assets/Output-9.png) |

</div>

## 🎥 Project Demonstration

Watch the complete project demonstration to understand database creation, table creation, sample data insertion, CRUD operations, and execution of SQL queries.

**Video:** `assets/Project Demonstration.mp4`

**[▶️ Open Project Demonstration Video](assets/Project%20Demonstration.mp4)**

## 🎯 Learning Outcomes

By completing this project, students learn:

- Understanding relational database management systems.
- Creating databases and relational tables using MySQL.
- Implementing Primary Keys and Foreign Keys.
- Managing students, departments, courses, and instructors.
- Performing CRUD operations.
- Establishing relationships between multiple tables.
- Retrieving related information using INNER JOIN and LEFT JOIN.
- Writing nested SQL queries using Subqueries.
- Applying aggregate functions for data analysis.
- Using GROUP BY and HAVING clauses.
- Performing date and string manipulation.
- Calculating running totals using Window Functions.
- Ranking records using DENSE_RANK().
- Applying conditional logic using CASE Expressions.
- Sorting and filtering database records.

## 📌 Project Snapshot

| Category | Details |
|---|---|
| Project Name | University Course Management System |
| Project Number | PR. 3 |
| Database | university_course_management |
| Language | SQL |
| DBMS | MySQL |
| Tables | 5 |
| Database Records | Students, Departments, Courses, Instructors, Enrollments |
| Primary Concepts | CRUD, Joins, Subqueries, Aggregate Functions |
| Advanced Concepts | Window Functions, DENSE_RANK(), CASE |
| IDE | MySQL Workbench |
| Output | SQL Query Results |

## 👨‍💻 Author

<div align="center">

### **Sujal Patel**

**SQL • MySQL • Database Management • Data Analysis**

This project was developed as a practical exercise in relational database management, university academic data organization, and advanced SQL operations.

</div>

---

<div align="center">

### 🎓 University Course Management System

**Create • Manage • Query • Analyze**

[⬆ Back to Top](#-university-course-management-system--advanced-sql-project)

</div>