create database data_transformer;
use data_transformer;

create table customers (
    customer_id int primary key,
    first_name varchar(30),
    last_name varchar(30),
    email varchar(30),
    registrationdate date
);

create table orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
);

create table employees (
    employee_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    department varchar(50),
    hire_date date,
    salary decimal(10,2)
);


insert into customers values
(1, "sujal", 'patel', "sujal@gmail.co", "2026-01-15"),
(2, "harsh", 'patel', "harsh@gmail.com", "2025-02-20"),
(3, "amit", "shah", "amit@gmail.com", "2026-03-10"),
(4, "rahul", "mehta", "rahul@gmail.com", "2026-04-05"),
(5, "neha", "joshi", "neha@gmail.com", "2024-05-12");

select * from customers;

insert into orders values
(101, 1, "2026-06-10", 1200),
(102, 2, "2026-06-15", 800),
(103, 1, "2026-07-20", 450),
(104, 3, "2026-07-25", 1500),
(105, 4, "2026-08-05", 600);

select * from orders;

insert into employees values
(1, "sujal", "smith", "hr", "2022-01-10", 50000),
(2, "harsh", "patel", "it", "2021-05-15", 75000),
(3, "amit", "shah", "sales", "2023-03-20", 35000),
(4, "rahul", "mehta", "it", "2020-07-25", 90000),
(5, "neha", "joshi", "hr", "2022-11-12", 45000);

select * from employees;

select * from customers inner join orders on customers.customer_id = orders.customer_id;

select * from customers left join orders on customers.customer_id = orders.customer_id;

select * from customers right join orders on customers.customer_id = orders.customer_id;

select * from customers left join orders on customers.customer_id = orders.customer_id
union
select * from customers right join orders on customers.customer_id = orders.customer_id;

select * from customers where customer_id in (select customer_id from orders where total_amount > (select avg(total_amount) from orders));

select * from employees where salary > (select avg(salary)from employees);

select order_id, year(order_date) as order_year,month(order_date) as order_month from orders;

select order_id, order_date, datediff(curdate(), order_date) as days_difference from orders;

select order_id, date_format(order_date, '%d-%b-%Y') as formatted_date from orders;

select customer_id, concat(first_name, ' ', last_name) as full_name from customers;

select replace(first_name, 'amit', 'amisha') as updated_name from customers;

select upper(first_name) as uppercase_name, lower(last_name) as lowercase_name from customers;

select trim(email) as trimmed_email from customers;

select order_id, total_amount, sum(total_amount) over (order by order_date) as running_total from orders;

select order_id, total_amount, rank() over (order by total_amount desc) as order_rank from orders;

select order_id, total_amount,
case when total_amount > 1000 then '10% discount' 
when total_amount > 500 then '5% discount' 
else 'no discount'
end as discount from orders;

select employee_id, first_name,salary,
case when salary > 70000 then 'high'
when salary > 40000 then 'medium'
else 'low'
end as salary_category from employees;