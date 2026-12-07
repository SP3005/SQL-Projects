 <div align="center">

# 🗄️ Data Transformer – Advanced SQL Data Analysis

### Corporate Data Analysis & Database Transformation Using MySQL

An advanced SQL project developed using **MySQL**. This project demonstrates relational database management, Joins, Subqueries, Date Functions, String Functions, Window Functions, and CASE Expressions for data transformation and analysis.

<p>
  <img src="https://img.shields.io/badge/SQL-Advanced-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/MySQL-8.x-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img src="https://img.shields.io/badge/Database-Relational-2E8B57?style=flat-square">
  <img src="https://img.shields.io/badge/Project-Data%20Transformer-orange?style=flat-square">
</p>

**Create → Insert → Join → Transform → Analyze → Report**

</div>

---

## 📌 Project Overview

**Data Transformer** is an advanced SQL database project developed using MySQL. It focuses on managing customer information, sales transactions, and employee performance data through SQL queries.

The project consists of three relational tables:

1. **Customers** – Stores customer information, email addresses, and registration dates.
2. **Orders** – Stores customer order information, order dates, and total amounts.
3. **Employees** – Stores employee details, departments, hire dates, and salaries.

The project demonstrates practical SQL concepts, including Joins, Subqueries, Date and String Manipulation Functions, Window Functions, and CASE Expressions.

## ✨ Features

| No. | Feature | Description |
|:---:|---|---|
| 1 | Database Creation | Create and select the Data_Transformer database |
| 2 | Customers Management | Store customer information |
| 3 | Orders Management | Manage customer orders and transaction amounts |
| 4 | Employees Management | Store employee and salary information |
| 5 | Primary Key | Uniquely identify records |
| 6 | Foreign Key | Establish relationships between tables |
| 7 | INNER JOIN | Retrieve matching customer and order records |
| 8 | LEFT JOIN | Retrieve all customers and matching orders |
| 9 | RIGHT JOIN | Retrieve all orders and matching customers |
| 10 | FULL OUTER JOIN | Retrieve all matching and non-matching records using UNION |
| 11 | Subqueries | Find customers and employees based on average values |
| 12 | Date Functions | Extract year, month, and calculate date differences |
| 13 | String Functions | Perform CONCAT, REPLACE, UPPER, LOWER, and TRIM |
| 14 | Window Functions | Calculate running totals using SUM() OVER() |
| 15 | RANK Function | Rank orders according to total amount |
| 16 | CASE Expression | Assign discounts based on order amounts |
| 17 | Salary Categorization | Categorize employee salaries into high, medium, and low |

## 🧰 Technologies Used

- **MySQL** – Relational database management system.
- **SQL** – Database creation, management, and advanced querying.
- **MySQL Workbench** – Writing and executing SQL queries.

## 📂 Project Structure

```text
📦 Project-2_Data_Transformer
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
│   └── 🎥 Project Demonstration.mp4
│
├── 📄 Data Transformer.sql
│
└── 📄 README.md
```

## 🚀 How to Run the Project

### 1. Install MySQL

Install MySQL Server and MySQL Workbench.

### 2. Open MySQL Workbench

Open MySQL Workbench and connect to your MySQL server.

### 3. Open SQL File

Open the `Data Transformer.sql` file in MySQL Workbench.

### 4. Execute SQL Queries

Run the SQL queries in sequence to create the database, tables, insert sample records, and perform advanced SQL operations.

### 5. Verify Database

Execute the following commands:

```sql
use data_transformer;

show tables;
```

To display all records:

```sql
select * from customers;

select * from orders;

select * from employees;
```

## 🗂️ Database Tables

### 1. Customers Table

Stores customer information.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Primary Key |
| first_name | VARCHAR(30) | Customer First Name |
| last_name | VARCHAR(30) | Customer Last Name |
| email | VARCHAR(30) | Customer Email |
| registrationdate | DATE | Registration Date |

### 2. Orders Table

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| order_id | INT | Primary Key |
| customer_id | INT | Foreign Key |
| order_date | DATE | Order Date |
| total_amount | DECIMAL(10,2) | Total Order Amount |

### 3. Employees Table

Stores employee information.

| Column | Data Type | Description |
|---|---|---|
| employee_id | INT | Primary Key |
| first_name | VARCHAR(50) | Employee First Name |
| last_name | VARCHAR(50) | Employee Last Name |
| department | VARCHAR(50) | Employee Department |
| hire_date | DATE | Employee Hire Date |
| salary | DECIMAL(10,2) | Employee Salary |

## 🔗 Database Relationships

The project uses Primary Keys and Foreign Keys to connect three relational tables.

```text
          CUSTOMERS
              |
              | customer_id
              |
              ▼
            ORDERS

          EMPLOYEES
        (Independent Table)
```

**Relationships:**

- One customer can have multiple orders.
- Each order belongs to a customer.
- The customer_id in the Orders table references the Customers table.
- The Employees table stores independent employee information.

## 💻 SQL Operations Performed

### 1. Database Creation

```sql
create database data_transformer;

use data_transformer;
```

### 2. Joins

The project demonstrates four types of joins to retrieve related customer and order information.

**INNER JOIN**

```sql
select *
from customers
inner join orders
on customers.customer_id = orders.customer_id;
```

**LEFT JOIN**

```sql
select *
from customers
left join orders
on customers.customer_id = orders.customer_id;
```

**RIGHT JOIN**

```sql
select *
from customers
right join orders
on customers.customer_id = orders.customer_id;
```

**FULL OUTER JOIN Using UNION**

```sql
select *
from customers
left join orders
on customers.customer_id = orders.customer_id

union

select *
from customers
right join orders
on customers.customer_id = orders.customer_id;
```

### 3. Subqueries

The project uses subqueries to retrieve records based on average values.

**Customers with orders above average amount**

```sql
select *
from customers
where customer_id in (
    select customer_id
    from orders
    where total_amount > (
        select avg(total_amount)
        from orders
    )
);
```

**Employees with above-average salary**

```sql
select *
from employees
where salary > (
    select avg(salary)
    from employees
);
```

### 4. Date Functions

The project uses date functions to extract and manipulate date information.

| Function | Purpose |
|---|---|
| YEAR() | Extract year from a date |
| MONTH() | Extract month from a date |
| DATEDIFF() | Calculate difference between dates |
| DATE_FORMAT() | Format dates into readable formats |

**Extract Year and Month**

```sql
select
order_id,
year(order_date) as order_year,
month(order_date) as order_month
from orders;
```

**Calculate Date Difference**

```sql
select
order_id,
order_date,
datediff(curdate(), order_date) as days_difference
from orders;
```

**Format Order Date**

```sql
select
order_id,
date_format(order_date, '%d-%b-%Y') as formatted_date
from orders;
```

### 5. String Functions

The project uses string functions to transform and manipulate text data.

| Function | Purpose |
|---|---|
| CONCAT() | Combine first name and last name |
| REPLACE() | Replace a particular word |
| UPPER() | Convert text into uppercase |
| LOWER() | Convert text into lowercase |
| TRIM() | Remove extra spaces |

**Concatenate Full Name**

```sql
select
customer_id,
concat(first_name, ' ', last_name) as full_name
from customers;
```

**Replace String**

```sql
select
replace(first_name, 'amit', 'amisha') as updated_name
from customers;
```

**Uppercase and Lowercase**

```sql
select
upper(first_name) as uppercase_name,
lower(last_name) as lowercase_name
from customers;
```

**Trim Extra Spaces**

```sql
select
trim(email) as trimmed_email
from customers;
```

### 6. Window Functions

The project uses window functions to perform calculations across multiple rows.

**Running Total**

```sql
select
order_id,
total_amount,
sum(total_amount) over (
    order by order_date
) as running_total
from orders;
```

**Rank Orders**

```sql
select
order_id,
total_amount,
rank() over (
    order by total_amount desc
) as order_rank
from orders;
```

### 7. CASE Expression

The project uses CASE expressions to apply conditional logic to order amounts and employee salaries.

**Assign Discounts**

```sql
select
order_id,
total_amount,
case
    when total_amount > 1000 then '10% discount'
    when total_amount > 500 then '5% discount'
    else 'no discount'
end as discount
from orders;
```

**Categorize Employee Salaries**

```sql
select
employee_id,
first_name,
salary,
case
    when salary > 70000 then 'high'
    when salary > 40000 then 'medium'
    else 'low'
end as salary_category
from employees;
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

</div>

## 🎥 Project Demonstration

Watch the complete project demonstration to understand database creation, table creation, sample data insertion, and execution of advanced SQL queries.

**Video:** `assets/Project Demonstration.mp4`
**[▶️ Open Project Demonstration Video](assets/Project%20Demonstration.mp4)**

## 🎯 Learning Outcomes

By completing this project, students learn:

- Understanding relational databases and MySQL.
- Creating databases and tables.
- Using Primary Keys and Foreign Keys.
- Understanding INNER JOIN, LEFT JOIN, and RIGHT JOIN.
- Performing FULL OUTER JOIN using UNION.
- Writing nested SQL queries using subqueries.
- Applying date functions for date manipulation.
- Using string functions for text transformation.
- Calculating running totals using window functions.
- Ranking records using the RANK() function.
- Applying conditional logic using CASE expressions.
- Analyzing customer orders and employee salary information.

## 📌 Project Snapshot

| Category | Details |
|---|---|
| Project Name | Data Transformer |
| Project Number | PR. 2 |
| Database | data_transformer |
| Language | SQL |
| DBMS | MySQL |
| Tables | Customers, Orders, Employees |
| Primary Concepts | Joins, Subqueries, Date Functions, String Functions |
| Advanced Concepts | Window Functions, RANK(), CASE |
| IDE | MySQL Workbench |
| Output | SQL Query Results |

## 👨‍💻 Author

<div align="center">

### **Sujal Patel**

**SQL • MySQL • Database Management • Data Transformation**

This project was developed as a practical exercise in advanced SQL operations, relational database management, and data analysis.

</div>

---

<div align="center">

### 🗄️ Data Transformer

**Create • Join • Transform • Analyze**

[⬆ Back to Top](#-data-transformer--advanced-sql-data-analysis)

</div>