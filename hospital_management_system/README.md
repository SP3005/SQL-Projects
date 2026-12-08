<div align="center">

# 🏥 Hospital Management System

### Patient, Doctor, Appointment & Billing Management Using MySQL

A SQL-based hospital database management project developed using **MySQL**. This project demonstrates relational database design, patient and doctor management, appointment scheduling, medical records, billing, admissions, table relationships, joins, subqueries, aggregate functions, date and string functions, and window functions.

<p>
  <img src="https://img.shields.io/badge/SQL-Database-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/Database-Relational-2E8B57?style=flat-square">
  <img src="https://img.shields.io/badge/Project-Hospital%20Management-orange?style=flat-square">
</p>

**Create → Insert → Retrieve → Update → Join → Analyze**

</div>

---

## 📌 Project Overview

The **Hospital Management System** is a relational database project developed using MySQL. It is designed to manage hospital information, including patients, doctors, departments, appointments, medical records, billing details, and patient admissions.

The project consists of eight main tables:

1. **Patients** – Stores patient personal and registration information.
2. **Doctors** – Stores doctor details, specialization, availability, consultation fees, and experience.
3. **Departments** – Stores hospital department information.
4. **Doctor_department** – Connects doctors with their departments.
5. **Appointments** – Stores patient appointment details and appointment status.
6. **Medical_records** – Stores patient diagnoses, prescriptions, and treatment dates.
7. **Billing** – Stores invoice amounts, payment status, and payment dates.
8. **Admissions** – Stores patient admission and discharge information.

The project demonstrates practical SQL concepts such as CRUD operations, primary keys, foreign keys, joins, subqueries, aggregate functions, date and string functions, conditional expressions, and window functions.

## ✨ Features

| No. | Feature | Description |
|:---:|---|---|
| 1 | Database Creation | Create and select the `hospital_management` database |
| 2 | Patient Management | Store and manage patient details |
| 3 | Doctor Management | Manage doctor information and specializations |
| 4 | Department Management | Store hospital department details |
| 5 | Doctor-Department Mapping | Connect doctors with departments |
| 6 | Appointment Management | Store appointment dates and statuses |
| 7 | Medical Records | Maintain diagnosis and prescription details |
| 8 | Billing Management | Manage invoices and payment information |
| 9 | Admissions Management | Store admission and discharge dates |
| 10 | Primary Keys | Uniquely identify records in each table |
| 11 | Foreign Keys | Establish relationships between tables |
| 12 | CRUD Operations | Insert, retrieve, update, and delete records |
| 13 | Filtering and Sorting | Use WHERE, AND, OR, IN, NOT IN, and ORDER BY |
| 14 | Aggregate Functions | Use SUM, AVG, COUNT, MIN, and MAX |
| 15 | Joins | Use INNER JOIN, LEFT JOIN, and RIGHT JOIN |
| 16 | Subqueries | Retrieve records using nested queries |
| 17 | UNION | Combine query results |
| 18 | Date Functions | Use DATE_SUB, MONTH, MONTHNAME, DATEDIFF, and DATE_FORMAT |
| 19 | String Functions | Use UPPER, TRIM, and COALESCE |
| 20 | Window Functions | Use RANK and SUM/COUNT with OVER |
| 21 | CASE Expression | Categorize doctors and patient risk levels |

## 🧰 Technologies Used

- **MySQL** – Relational database management system.
- **SQL** – Database creation, management, and querying.
- **MySQL Workbench** – Writing and executing SQL queries.

## 📂 Project Structure

```text
📦 hospital_management_system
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
│   ├── 🖼️ Output-10.png
│   ├── 🖼️ Output-11.png
│   ├── 🖼️ Output-12.png
│   ├── 🖼️ Output-13.png
│   ├── 🖼️ Output-14.png
│   ├── 🖼️ Output-15.png
│   ├── 🖼️ Output-16.png
│   └── 🖼️ Output-17.png
│
├── 📄 hospital_management.sql
│
└── 📄 README.md
```

## 🚀 How to Run the Project

### 1. Install MySQL

Install MySQL Server and MySQL Workbench on your computer.

### 2. Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### 3. Open SQL File

Open the `hospital_management.sql` file in MySQL Workbench.

### 4. Execute SQL Queries

Run the SQL script in sequence to create the database, tables, relationships, insert sample records, and execute queries.

### 5. Verify Database

Execute the following commands:

```sql
USE hospital_management;

SHOW TABLES;
```

To display all records:

```sql
SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM departments;
SELECT * FROM doctor_department;
SELECT * FROM appointments;
SELECT * FROM medical_records;
SELECT * FROM billing;
SELECT * FROM admissions;
```

## 🗂️ Database Tables

### 1. Patients Table

Stores patient personal and registration information.

| Column | Data Type | Description |
|---|---|---|
| patient_id | INT | Primary Key, Auto Increment |
| name | VARCHAR(30) | Patient Name |
| dob | DATE | Date of Birth |
| gender | VARCHAR(15) | Patient Gender |
| phone_number | VARCHAR(15) | Contact Number |
| email | VARCHAR(30) | Email Address |
| address | VARCHAR(50) | Patient Address |
| registration_date | DATE | Registration Date |

### 2. Doctors Table

Stores doctor details and professional information.

| Column | Data Type | Description |
|---|---|---|
| doctor_id | INT | Primary Key, Auto Increment |
| name | VARCHAR(30) | Doctor Name |
| specialization | VARCHAR(30) | Doctor Specialization |
| phone_number | VARCHAR(15) | Contact Number |
| email | VARCHAR(30) | Email Address |
| available_days | VARCHAR(50) | Available Days |
| consultation_fee | DECIMAL(10,2) | Consultation Fee |
| experience_years | INT | Years of Experience |

### 3. Departments Table

Stores hospital department information.

| Column | Data Type | Description |
|---|---|---|
| department_id | INT | Primary Key, Auto Increment |
| department_name | VARCHAR(50) | Department Name |

### 4. Doctor_department Table

Connects doctors with their departments.

| Column | Data Type | Description |
|---|---|---|
| doctor_id | INT | Foreign Key |
| department_id | INT | Foreign Key |

**Primary Key:** Combined key of `doctor_id` and `department_id`.

### 5. Appointments Table

Stores patient appointment details.

| Column | Data Type | Description |
|---|---|---|
| appointment_id | INT | Primary Key, Auto Increment |
| patient_id | INT | Foreign Key |
| doctor_id | INT | Foreign Key |
| appointment_date | DATETIME | Appointment Date and Time |
| status | VARCHAR(20) | Appointment Status |

### 6. Medical_records Table

Stores patient diagnosis and treatment information.

| Column | Data Type | Description |
|---|---|---|
| record_id | INT | Primary Key, Auto Increment |
| patient_id | INT | Foreign Key |
| doctor_id | INT | Foreign Key |
| diagnosis | VARCHAR(50) | Diagnosis Details |
| prescription | VARCHAR(50) | Prescription Details |
| treatment_date | DATE | Treatment Date |

### 7. Billing Table

Stores patient invoice and payment information.

| Column | Data Type | Description |
|---|---|---|
| invoice_id | INT | Primary Key, Auto Increment |
| patient_id | INT | Foreign Key |
| appointment_id | INT | Foreign Key |
| amount | DECIMAL(10,2) | Invoice Amount |
| payment_status | VARCHAR(20) | Payment Status |
| payment_date | DATE | Payment Date |

### 8. Admissions Table

Stores patient admission and discharge information.

| Column | Data Type | Description |
|---|---|---|
| admission_id | INT | Primary Key, Auto Increment |
| patient_id | INT | Foreign Key |
| admission_date | DATE | Admission Date |
| discharge_date | DATE | Discharge Date |

## 🔗 Database Relationships

The project uses Primary Keys and Foreign Keys to connect the eight relational tables.

```text
                    PATIENTS
                   /   |    \
                  /    |     \
                 ▼     ▼      ▼
          APPOINTMENTS  |   ADMISSIONS
             |    |     |
             |    |     ▼
             |    |  MEDICAL_RECORDS
             |    |       ▲
             ▼    ▼       |
           BILLING       DOCTORS
                           |
                           ▼
                    DOCTOR_DEPARTMENT
                           |
                           ▼
                      DEPARTMENTS
```

**Relationships:**

- One patient can have multiple appointments.
- One doctor can handle multiple appointments.
- Doctors can be connected to departments through the `doctor_department` table.
- One patient can have multiple medical records.
- One doctor can create multiple medical records.
- Patient billing records are connected to patients and appointments.
- One patient can have admission records.
- Foreign keys help maintain relationships between related tables.

## 💻 SQL Operations Performed

### 1. Database Creation

```sql
CREATE DATABASE hospital_management;

USE hospital_management;
```

### 2. CRUD Operations

The project demonstrates the four basic CRUD operations.

| Operation | SQL Command | Purpose |
|---|---|---|
| Create | INSERT | Add new records |
| Read | SELECT | Retrieve records |
| Update | UPDATE | Modify existing records |
| Delete | DELETE | Remove records |

### 3. Filtering and Sorting

The project uses WHERE, AND, OR, NOT IN, and ORDER BY clauses to retrieve and organize records.

```sql
-- Find doctors by specialization
SELECT * FROM doctors
WHERE specialization = 'cardiology'
OR specialization = 'neurology';

-- Find scheduled appointments for a doctor
SELECT * FROM appointments
WHERE status = 'scheduled'
AND doctor_id = 2;

-- Sort doctors by specialization
SELECT * FROM doctors
ORDER BY specialization ASC;
```

### 4. Aggregate Functions

The project uses aggregate functions to calculate and summarize hospital data.

| Function | Purpose |
|---|---|
| SUM() | Calculate total revenue |
| AVG() | Calculate average consultation fee |
| COUNT() | Count records |
| MAX() | Find the highest value |
| MIN() | Find the lowest value |

Example:

```sql
-- Calculate total paid revenue
SELECT SUM(amount) AS total_revenue
FROM billing
WHERE payment_status = 'paid';

-- Calculate average consultation fee
SELECT AVG(consultation_fee) AS average_consultation_fee
FROM doctors;
```

### 5. JOIN Operations

The project uses joins to retrieve related information from multiple tables.

```sql
-- Display doctors and their departments
SELECT d.doctor_id, d.name, d.specialization, dp.department_name
FROM doctors d
INNER JOIN doctor_department dd
ON d.doctor_id = dd.doctor_id
INNER JOIN departments dp
ON dd.department_id = dp.department_id;
```

Join types demonstrated:

- **INNER JOIN** – Returns matching records from both tables.
- **LEFT JOIN** – Returns all records from the left table and matching records from the right table.
- **RIGHT JOIN** – Returns all records from the right table and matching records from the left table.

### 6. Subqueries

Subqueries are used to retrieve records based on the results of another query.

```sql
-- Find the patient with the highest total billing amount
SELECT *
FROM patients
WHERE patient_id = (
    SELECT patient_id
    FROM billing
    GROUP BY patient_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
);
```

### 7. Top 5 Patients by Billing Amount

```sql
SELECT p.patient_id, p.name,
SUM(b.amount) AS total_amount
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_amount DESC
LIMIT 5;
```

### 8. Doctor with the Highest Completed Visits

```sql
SELECT d.doctor_id, d.name,
COUNT(a.appointment_id) AS total_visits
FROM doctors d
JOIN appointments a
ON d.doctor_id = a.doctor_id
WHERE a.status = 'completed'
GROUP BY d.doctor_id, d.name
ORDER BY total_visits DESC
LIMIT 1;
```

### 9. Date and Time Functions

The project demonstrates date and time functions to work with hospital records.

| Function | Purpose |
|---|---|
| DATE_SUB() | Subtract an interval from a date |
| MONTH() | Extract the month number |
| MONTHNAME() | Get the month name |
| DATEDIFF() | Calculate the difference between dates |
| DATE_FORMAT() | Format a date |

Example:

```sql
-- Calculate patient hospital stay
SELECT admission_id, patient_id,
admission_date, discharge_date,
DATEDIFF(discharge_date, admission_date) AS total_stay_days
FROM admissions;
```

### 10. String Functions

The project uses string functions to format and handle text values.

| Function | Purpose |
|---|---|
| UPPER() | Convert text to uppercase |
| TRIM() | Remove extra spaces |
| COALESCE() | Return the first non-NULL value |

Example:

```sql
-- Display patient names in uppercase
SELECT patient_id, UPPER(name) AS patient_name
FROM patients;

-- Display a default value when phone number is NULL
SELECT patient_id, name,
COALESCE(phone_number, 'Not Available') AS phone_number
FROM patients;
```

### 11. CASE Expression

The CASE expression is used to categorize patients according to their number of medical records.

```sql
SELECT p.patient_id, p.name,
COUNT(mr.record_id) AS total_medical_records,
CASE
    WHEN COUNT(mr.record_id) > 5 THEN 'high'
    WHEN COUNT(mr.record_id) BETWEEN 3 AND 5 THEN 'medium'
    ELSE 'low'
END AS patient_risk_level
FROM patients p
LEFT JOIN medical_records mr
ON p.patient_id = mr.patient_id
GROUP BY p.patient_id, p.name;
```

The project also uses CASE to categorize doctors based on their years of experience.

### 12. Window Functions

The project demonstrates window functions such as RANK(), SUM() OVER(), and COUNT() OVER().

```sql
-- Rank doctors by number of patients
SELECT d.doctor_id, d.name,
COUNT(DISTINCT a.patient_id) AS total_patients,
RANK() OVER (
    ORDER BY COUNT(DISTINCT a.patient_id) DESC
) AS doctor_rank
FROM doctors d
LEFT JOIN medical_records mr
ON d.doctor_id = mr.doctor_id
LEFT JOIN appointments a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name;
```

Other window-function examples in the SQL file include cumulative monthly revenue and running total appointments.

## 📷 Output Gallery

All 17 project execution screenshots are available in the `assets` folder.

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

| Output 9 | Output 10 |
|:---:|:---:|
| ![Output 9](assets/Output-9.png) | ![Output 10](assets/Output-10.png) |
| [View Output 9](assets/Output-9.png) | [View Output 10](assets/Output-10.png) |

| Output 11 | Output 12 |
|:---:|:---:|
| ![Output 11](assets/Output-11.png) | ![Output 12](assets/Output-12.png) |
| [View Output 11](assets/Output-11.png) | [View Output 12](assets/Output-12.png) |

| Output 13 | Output 14 |
|:---:|:---:|
| ![Output 13](assets/Output-13.png) | ![Output 14](assets/Output-14.png) |
| [View Output 13](assets/Output-13.png) | [View Output 14](assets/Output-14.png) |

| Output 15 | Output 16 |
|:---:|:---:|
| ![Output 15](assets/Output-15.png) | ![Output 16](assets/Output-16.png) |
| [View Output 15](assets/Output-15.png) | [View Output 16](assets/Output-16.png) |

### Output 17

![Output 17](assets/Output-17.png)

[View Output 17](assets/Output-17.png)

</div>

## 🎯 Learning Outcomes

By completing this project, students learn:

- Understanding relational databases and MySQL.
- Creating databases and tables.
- Managing patient, doctor, and department information.
- Managing appointments, medical records, billing, and admissions.
- Using Primary Keys and Foreign Keys.
- Understanding one-to-many and many-to-many relationships.
- Performing CRUD operations.
- Applying WHERE, AND, OR, IN, NOT IN, and ORDER BY clauses.
- Using aggregate functions such as SUM, AVG, COUNT, MIN, and MAX.
- Retrieving data from multiple tables using JOIN operations.
- Writing subqueries and combining results using UNION.
- Using date and string manipulation functions.
- Applying CASE expressions for data categorization.
- Using window functions such as RANK() and SUM() OVER().
- Analyzing hospital appointments, revenue, and patient records using SQL.

## 📌 Project Snapshot

| Category | Details |
|---|---|
| Project Name | Hospital Management System |
| Database | hospital_management |
| Language | SQL |
| DBMS | MySQL |
| Tables | 8 |
| Main Tables | Patients, Doctors, Departments, Doctor_department, Appointments, Medical_records, Billing, Admissions |
| Primary Concepts | CRUD, Keys, Constraints, Joins, Subqueries, Aggregates, Window Functions |
| IDE | MySQL Workbench |
| Output | SQL Query Results |
| Screenshots | 17 |

## 👨‍💻 Author

**SUJAL PATEL**

**SQL • MySQL • Database Management • Query Writing**

This project was developed as a practical exercise in relational database design, SQL query execution, and hospital data management.

---

<div align="center">

### 🏥 Hospital Management System

**Manage • Organize • Retrieve • Analyze**

[⬆ Back to Top](#-hospital-management-system)

</div>