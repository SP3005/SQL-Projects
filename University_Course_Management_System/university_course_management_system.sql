create database university_course_management;
use university_course_management;


create table departments (
departmentid int primary key auto_increment,
departmentname varchar(100) not null
);

create table students (
studentid int primary key auto_increment,
firstname varchar(50) not null,
lastname varchar(50) not null,
email varchar(100) unique,
birthdate date,
enrollmentdate date,
study_year int
);

create table courses (
courseid int primary key auto_increment,
coursename varchar(100) not null,
departmentid int,
credits int,
foreign key (departmentid) references departments(departmentid)
);

create table instructors (
instructorid int primary key auto_increment,
firstname varchar(50) not null,
lastname varchar(50) not null,
email varchar(100) unique,
departmentid int,
salary decimal(10,2),
foreign key (departmentid) references departments(departmentid)
);

create table enrollments (
enrollmentid int primary key auto_increment,
studentid int not null,
courseid int not null,
enrollmentdate date,
foreign key (studentid) references students(studentid),
foreign key (courseid) references courses(courseid),
unique (studentid, courseid)
);

insert into departments (departmentname) values
("Computer Engineering"),
("Mathematics"),
("Information Technology"),
("Business Studies"),
("Mechanical Engineering");


insert into students(firstname, lastname, email, birthdate, enrollmentdate, study_year) values
("Meet", "Shah", "meet@gmail.com", "2004-06-15", "2023-08-01", 3),
("Karan", "Patel", "karan@gmail.com", "2003-04-20", "2022-08-01", 4),
("Nisha", "Desai", "nisha@gmail.com", "2005-09-12", "2024-07-10", 2),
("Yash", "Trivedi", "yash@gmail.com", "2004-11-25", "2023-08-15", 3),
("Mansi", "Joshi", "mansi@gmail.com", "2006-02-18", "2025-07-01", 1),
("Dev", "Mehta", "dev@gmail.com", "2005-05-22", "2024-08-01", 2),
("Rohan", "Dave", "rohan@gmail.com", "2003-12-10", "2022-07-20", 4),
("Isha", "Rana", "isha@gmail.com", "2006-03-14", "2025-08-01", 1),
("Parth", "Bhatt", "parth@gmail.com", "2005-07-08", "2024-07-15", 2),
("Diya", "Shah", "diya@gmail.com", "2004-01-19", "2023-08-10", 3),
("Krish", "Modi", "krish@gmail.com", "2006-10-05", "2025-07-25", 1),
("Tina", "Kapadia", "tina@gmail.com", "2003-09-11", "2022-08-01", 4);



insert into courses(courseid, coursename, departmentid, credits) values
(101, "Database Management", 1, 3),
(102, "Java Programming", 1, 4),
(103, "Linear Algebra", 2, 3),
(104, "Advanced Calculus", 2, 4),
(105, "Business Statistics", 2, 3),
(106, "Python Programming", 3, 4),
(107, "Web Technology", 3, 3),
(108, "Business Management", 4, 3),
(109, "Discrete Mathematics", 2, 4),
(110, "Probability Theory", 2, 3),
(111, "Engineering Mechanics", 5, 4);


insert into instructors(firstname, lastname, email, departmentid, salary) values
("Aarav", "Desai", "aarav@univ.com", 1, 68000),
("Meera", "Joshi", "meera@univ.com", 2, 59000),
("Rishi", "Shah", "rishi@univ.com", 1, 78000),
("Pooja", "Mehta", "pooja@univ.com", 3, 64000),
("Nirav", "Patel", "nirav@univ.com", 4, 56000),
("Sanjay", "Rana", "sanjay@univ.com", 5, 61000);

insert into enrollments(studentid, courseid, enrollmentdate) values
(1, 101, "2025-01-01"),
(2, 101, "2025-01-02"),
(3, 101, "2025-01-03"),
(4, 101, "2025-01-04"),
(5, 101, "2025-01-05"),
(6, 101, "2025-01-06"),
(7, 101, "2025-01-07"),
(8, 101, "2025-01-08"),
(9, 101, "2025-01-09"),
(10, 101, "2025-01-10"),
(11, 101, "2025-01-11"),
(1, 102, "2025-02-01"),
(2, 102, "2025-02-02"),
(3, 102, "2025-02-03"),
(4, 102, "2025-02-04"),
(5, 102, "2025-02-05"),
(6, 102, "2025-02-06"),
(7, 102, "2025-02-07"),
(1, 103, "2025-03-01"),
(2, 103, "2025-03-02"),
(3, 103, "2025-03-03"),
(8, 103, "2025-03-04"),
(9, 103, "2025-03-05"),
(4, 104, "2025-03-06"),
(5, 104, "2025-03-07"),
(6, 105, "2025-03-08"),
(7, 105, "2025-03-09"),
(1, 106, "2025-04-01"),
(2, 106, "2025-04-02"),
(3, 107, "2025-04-03"),
(4, 107, "2025-04-04"),
(5, 108, "2025-04-05");



insert into departments (departmentname) values 
("Artificial Intelligence");

insert into students(firstname, lastname, email, birthdate, enrollmentdate, study_year) values
("Aman", "Verma", "aman@gmail.com", "2004-05-10", "2023-08-01", 3);

insert into courses(coursename, departmentid, credits) values
("Cloud Computing", 3, 4);

insert into instructors(firstname, lastname, email, departmentid, salary) values
("Viral", "Soni", "viral@univ.com", 1, 72000);

insert into enrollments(studentid, courseid, enrollmentdate) values
(8, 104, "2025-05-01");

update departments set departmentname = "Artificial Intelligence and Data Science" where departmentid = 6;

update students set study_year = 4 where studentid = 13;

update courses set credits = 5 where courseid = 112;

update instructors set salary = 75000 where instructorid = 7;

update enrollments set enrollmentdate = "2025-06-01" where enrollmentid = 33;

delete from enrollments where enrollmentid = 33;

delete from instructors where instructorid = 7;

delete from courses where courseid = 112;

delete from students where studentid = 13;

delete from departments where departmentid = 6;

select * from students where enrollmentdate > "2022-12-31";

select * from courses where departmentid = 2 limit 5;

select courseid, count(studentid) as total_students from enrollments
group by courseid
having count(studentid) > 5;

select s.studentid, s.firstname, s.lastname from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename in ("Database Management", "Java Programming")
group by s.studentid, s.firstname, s.lastname
having count(distinct c.coursename) = 2;

select distinct s.* from students s
join enrollments e on s.studentid = e.studentid
join courses c on e.courseid = c.courseid
where c.coursename in ("Database Management", "Java Programming");

select avg(credits) as average_credits from courses;

select max(i.salary) as maximum_salary from instructors i
join departments d on i.departmentid = d.departmentid
where d.departmentname = "Computer Engineering";

select d.departmentname, count(distinct e.studentid) as total_students from departments d
join courses c on d.departmentid = c.departmentid
join enrollments e on c.courseid = e.courseid
group by d.departmentid, d.departmentname;

select s.firstname, s.lastname, c.coursename from students s
inner join enrollments e on s.studentid = e.studentid
inner join courses c on e.courseid = c.courseid;

select s.firstname, s.lastname, c.coursename from students s
left join enrollments e on s.studentid = e.studentid
left join courses c on e.courseid = c.courseid;

select d.departmentname, c.coursename from departments d
left join courses c on d.departmentid = c.departmentid;

select * from students
where studentid in (select studentid from enrollments
where courseid in (select courseid from enrollments group by courseid having count(studentid) > 5)
);

select * from instructors where salary > (select avg(salary) from instructors);

select count(*) as total_students from students;

select max(credits) as highest_credits from courses;

select min(salary) as lowest_salary from instructors;

select d.departmentname, avg(i.salary) as average_salary from departments d
join instructors i on d.departmentid = i.departmentid
group by d.departmentid, d.departmentname;

select firstname, lastname, year(enrollmentdate) as enrollment_year from students;

select concat(firstname, " ", lastname) as instructor_name from instructors;

select upper(firstname) as student_name from students;

select lower(firstname) as student_name from students;

select firstname, length(firstname) as name_length from students;

select firstname, lastname, timestampdiff(year, birthdate, curdate()) as age from students;

select * from students where firstname like "A%";

select * from courses where credits between 3 and 4;

select courseid, count(*) as total_enrollments, sum(count(*)) over (order by courseid) as running_total from enrollments group by courseid;

select courseid,count(studentid) as total_students, dense_rank() over (order by count(studentid) desc) as course_rank
from enrollments group by courseid;

select firstname, lastname, study_year,
case when study_year >= 3 then "Senior"
else "Junior"
end as student_category from students;

select coursename, credits,
case
when credits >= 4 then "High Credits"
when credits = 3 then "Medium Credits"
else "Low Credits"
end as credit_category from courses;

select * from courses order by credits desc;

select s.* from students s
left join enrollments e on s.studentid = e.studentid where e.enrollmentid is null;

select c.coursename,count(e.studentid) as total_students from courses c
join enrollments e on c.courseid = e.courseid
group by c.courseid, c.coursename
order by total_students desc limit 1;