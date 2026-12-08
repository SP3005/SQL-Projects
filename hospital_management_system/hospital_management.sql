create database hospital_management;
use hospital_management;


create table Patients(
patient_id int primary key auto_increment,
name varchar(30),
dob date,
gender varchar(15),
phone_number varchar(15),
email varchar(30),
address varchar(50),
registration_date date
);


create table Doctors(
doctor_id int primary key auto_increment,
name varchar(30),
specialization varchar(30),
phone_number varchar(15),
email varchar(30),
available_days varchar(50),
consultation_fee decimal(10,2),
experience_years int
);


create table Departments(
department_id int primary key auto_increment,
department_name varchar(50)
);

create table doctor_department (
doctor_id int,
department_id int,
primary key (doctor_id, department_id),
foreign key (doctor_id) references doctors(doctor_id),
foreign key (department_id) references departments(department_id)
);

create table appointments (
appointment_id int primary key auto_increment,
patient_id int,
doctor_id int,
appointment_date datetime,
status varchar(20),
foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references doctors(doctor_id)
);

create table medical_records (
record_id int primary key auto_increment,
patient_id int,
doctor_id int,
diagnosis varchar(50),
prescription varchar(50),
treatment_date date,
foreign key (patient_id) references patients(patient_id),
foreign key (doctor_id) references doctors(doctor_id)
);

create table billing (
invoice_id int primary key auto_increment,
patient_id int,
appointment_id int,
amount decimal(10,2),
payment_status varchar(20),
payment_date date,
foreign key (patient_id) references patients(patient_id),
foreign key (appointment_id) references appointments(appointment_id)
);

create table admissions (
admission_id int primary key auto_increment,
patient_id int,
admission_date date,
discharge_date date,
foreign key (patient_id) references patients(patient_id)
);

insert into patients(name, dob, gender, phone_number, email, address, registration_date) values
('rahul sharma', '1995-05-12', 'male', '9876543210', 'rahul@gmail.com', 'ahmedabad', '2026-01-10'),
('priya patel', '1998-08-20', 'female', '9876543211', 'priya@gmail.com', 'gandhinagar', '2026-02-15'),
('amit shah', '1985-03-18', 'male', '9876543212', 'amit@gmail.com', 'surat', '2025-06-10'),
('neha mehta', '2000-11-25', 'female', '9876543213', 'neha@gmail.com', 'vadodara', '2026-03-05'),
('karan desai', '1992-07-14', 'male', '9876543214', 'karan@gmail.com', 'ahmedabad', '2025-09-12'),
('pooja joshi', '1997-02-10', 'female', '9876543215', 'pooja@gmail.com', 'rajkot', '2025-12-20'),
('rohan verma', '1988-09-30', 'male', '9876543216', 'rohan@gmail.com', 'gandhinagar', '2026-04-01'),
('sneha trivedi', '2001-04-16', 'female', '9876543217', 'sneha@gmail.com', 'ahmedabad', '2025-05-18'),
('vikas patel', '1990-12-05', 'male', null, 'vikas@gmail.com', 'surat', '2026-05-10'),
('anjali shah', '1999-06-22', 'female', '9876543219', 'anjali@gmail.com', 'vadodara', '2025-08-25');

select * from patients;

insert into doctors(name, specialization, phone_number, email, available_days, consultation_fee, experience_years) values
('dr. rajesh kumar', 'cardiology', '9000000001', 'rajesh@hospital.com', 'monday, wednesday', 1500, 20),
('dr. meera patel', 'neurology', '9000000002', 'meera@hospital.com', 'tuesday, thursday', 2000, 12),
('dr. amit shah', 'dermatology', '9000000003', 'amit@hospital.com', 'monday, friday', 1200, 8),
('dr. neha joshi', 'orthopedics', '9000000004', 'neha@hospital.com', 'wednesday, saturday', 1800, 16),
('dr. karan mehta', 'cardiology', '9000000005', 'karan@hospital.com', 'tuesday, friday', 2500, 5),
('dr. pooja desai', 'pediatrics', '9000000006', 'pooja@hospital.com', 'monday, thursday', 1000, 3),
('dr. rahul verma', 'neurology', '9000000007', 'rahul@hospital.com', 'wednesday, friday', 2200, 18),
('dr. sneha shah', 'dermatology', '9000000008', 'sneha@hospital.com', 'tuesday, saturday', 1300, 10),
('dr. vikas patel', 'general medicine', '9000000009', 'vikas@hospital.com', 'monday, wednesday', 800, 2),
('dr. anjali mehta', 'orthopedics', '9000000010', 'anjali@hospital.com', 'thursday, saturday', 1600, 14);

select * from doctors;

insert into departments (department_name) values
('cardiology'),
('neurology'),
('dermatology'),
('orthopedics'),
('pediatrics'),
('general medicine');

select * from departments;

insert into doctor_department (doctor_id, department_id) values
(1, 1), 
(2, 2), 
(3, 3), 
(4, 4), 
(5, 1),
(6, 5), 
(7, 2), 
(8, 3), 
(9, 6), 
(10, 4);

select * from doctor_department;

insert into appointments (patient_id, doctor_id, appointment_date, status) values
(1, 1, '2026-01-15 10:00:00', 'completed'),
(2, 2, '2026-02-18 11:00:00', 'completed'),
(3, 3, '2026-03-10 12:00:00', 'completed'),
(4, 4, '2026-04-05 09:00:00', 'scheduled'),
(5, 5, '2026-05-15 10:30:00', 'completed'),
(6, 6, '2026-06-20 11:30:00', 'cancelled'),
(7, 7, '2026-07-10 12:30:00', 'completed'),
(8, 8, '2026-08-15 09:30:00', 'scheduled'),
(1, 1, '2026-09-10 10:00:00', 'completed'),
(2, 3, '2026-10-05 11:00:00', 'completed'),
(3, 4, '2026-11-15 12:00:00', 'scheduled'),
(4, 5, '2026-12-01 09:00:00', 'completed'),
(5, 2, '2026-12-05 10:00:00', 'scheduled'),
(6, 6, '2025-03-10 11:00:00', 'cancelled'),
(7, 7, '2025-05-15 12:00:00', 'completed'),
(8, 8, '2025-07-20 09:00:00', 'completed'),
(9, 9, '2026-11-20 10:00:00', 'scheduled'),
(10, 10, '2026-12-06 11:00:00', 'completed');

select * from appointments;

insert into medical_records(patient_id, doctor_id, diagnosis, prescription, treatment_date) values
(1, 1, 'heart checkup', 'heart medication', '2026-01-15'),
(1, 1, 'blood pressure', 'bp medication', '2026-02-15'),
(1, 2, 'headache', 'pain relief medicine', '2026-03-15'),
(1, 3, 'skin allergy', 'skin cream', '2026-04-15'),
(1, 1, 'heart checkup', 'regular medication', '2026-05-15'),
(1, 2, 'migraine', 'migraine medicine', '2026-06-15'),
(2, 2, 'migraine', 'migraine medicine', '2026-02-18'),
(2, 3, 'skin allergy', 'skin cream', '2026-03-18'),
(2, 4, 'joint pain', 'pain relief medicine', '2026-04-18'),
(3, 3, 'skin infection', 'antibiotics', '2026-03-10'),
(3, 4, 'back pain', 'pain relief medicine', '2026-04-10'),
(3, 5, 'heart checkup', 'heart medication', '2026-05-10'),
(4, 4, 'bone fracture', 'calcium tablets', '2026-04-05'),
(4, 5, 'general checkup', 'regular medication', '2026-05-05'),
(4, 6, 'fever', 'fever medicine', '2026-06-05'),
(5, 5, 'heart checkup', 'heart medication', '2026-05-15'),
(5, 2, 'migraine', 'migraine medicine', '2026-06-15'),
(6, 6, 'fever', 'fever medicine', '2026-06-20'),
(7, 7, 'neurological checkup', 'regular medication', '2026-07-10'),
(8, 8, 'skin allergy', 'skin cream', '2026-08-15'),
(10, 10, 'knee pain', 'pain relief medicine', '2026-12-06');

select * from medical_records;

insert into billing(patient_id, appointment_id, amount, payment_status, payment_date) values
(1, 1, 1500, 'paid', '2026-01-15'),
(2, 2, 2000, 'paid', '2026-02-18'),
(3, 3, 1200, 'paid', '2026-03-10'),
(4, 4, 1800, 'pending', null),
(5, 5, 2500, 'paid', '2026-05-15'),
(6, 6, 1000, 'cancelled', null),
(7, 7, 2200, 'paid', '2026-07-10'),
(8, 8, 1300, 'pending', null),
(1, 9, 1500, 'paid', '2026-09-10'),
(2, 10, 1200, 'paid', '2026-10-05'),
(3, 11, 1800, 'pending', null),
(4, 12, 2500, 'paid', '2026-12-01'),
(5, 13, 2000, 'pending', null),
(6, 14, 1000, 'cancelled', null),
(7, 15, 2200, 'paid', '2025-05-15'),
(8, 16, 1300, 'paid', '2025-07-20'),
(9, 17, 800, 'pending', null),
(10, 18, 1600, 'paid', '2026-12-06');

select * from billing;

insert into admissions (patient_id, admission_date, discharge_date)
values
(1, '2026-01-10', '2026-01-15'),
(2, '2026-02-15', '2026-02-18'),
(3, '2026-03-05', '2026-03-10'),
(4, '2026-04-01', '2026-04-05'),
(5, '2026-05-10', '2026-05-15'),
(6, '2026-06-15', '2026-06-20'),
(7, '2026-07-05', '2026-07-10'),
(8, '2026-08-10', '2026-08-15');

select * from admissions;


insert into patients (name, dob, gender, phone_number, email, address, registration_date) values
('harsh patel', '2002-05-10', 'male', '9876500000', 'harsh@gmail.com', 'ahmedabad', '2026-12-08');

select * from patients;

insert into doctors (name, specialization, phone_number, email, available_days, consultation_fee, experience_years) values
('dr. arjun patel', 'cardiology', '9000000011', 'arjun@hospital.com', 'monday, friday', 1700, 7);

select * from doctors;

insert into appointments (patient_id, doctor_id, appointment_date, status) values
(11, 11, '2026-12-10 10:00:00', 'scheduled');

select * from appointments;

update patients set address ='surat' where patient_id = 1;

select * from patients;

select * from patients where registration_date >= date_sub(curdate(), interval 1 year);

select p.patient_id, p.name, sum(b.amount) as total_amount from patients p join billing b
on p.patient_id = b.patient_id group by p.patient_id, p.name order by total_amount desc limit 5;

select * from doctors where consultation_fee > 71000;

select * from appointments where status = 'scheduled' and doctor_id = 2;

select * from doctors where specialization = 'cardiology' or specialization = 'neurology';

select * from patients where patient_id not in (select distinct patient_id from appointments where appointment_date >= date_sub(curdate(), interval 1 year));

select * from doctors order by specialization asc;

select d.doctor_id, d.name, count(distinct a.patient_id) as total_patients from doctors d
left join appointments a on d.doctor_id = a.doctor_id group by d.doctor_id, d.name;

select dp.department_name, sum(b.amount) as total_revenue
from departments dp join doctor_department dd on dp.department_id = dd.department_id
join doctors d on dd.doctor_id = d.doctor_id
join appointments a on d.doctor_id = a.doctor_id
join billing b on a.appointment_id = b.appointment_id
where b.payment_status = 'paid' group by dp.department_id, dp.department_name order by total_revenue desc;

select sum(amount) as total_revenue from billing where payment_status = 'paid';

select d.doctor_id, d.name, count(a.appointment_id) as total_visits
from doctors d join appointments a on d.doctor_id = a.doctor_id
where a.status = 'completed' group by d.doctor_id, d.name order by total_visits desc limit 1;

select avg(consultation_fee) as average_consultation_fee from doctors;

alter table medical_records add constraint fk_medical_patient foreign key (patient_id) references patients(patient_id);

alter table medical_records add constraint fk_medical_doctor foreign key (doctor_id) references doctors(doctor_id);

alter table billing add constraint fk_billing_patient foreign key (patient_id) references patients(patient_id);

alter table billing add constraint fk_billing_appointment foreign key (appointment_id) references appointments(appointment_id);

show create table medical_records;
show create table billing;

select d.doctor_id, d.name, d.specialization, dp.department_name
from doctors d inner join doctor_department dd on d.doctor_id = dd.doctor_id
inner join departments dp on dd.department_id = dp.department_id;

select p.patient_id, p.name, a.appointment_id, a.appointment_date, a.status
from patients p left join appointments a on p.patient_id = a.patient_id and a.status = 'completed';

select a.appointment_id, a.patient_id, a.doctor_id, a.appointment_date
from billing b right join appointments a on b.appointment_id = a.appointment_id where b.invoice_id is null;

select p.patient_id, p.name, a.appointment_id
from patients p left join appointments a on p.patient_id = a.patient_id where a.appointment_id is null
union
select p.patient_id, p.name, a.appointment_id
from appointments a left join patients p on a.patient_id = p.patient_id where p.patient_id is null;

select * from doctors where doctor_id in (select doctor_id from appointments group by doctor_id having count(distinct patient_id) > 50);

select *from patients where patient_id = (select patient_id from billing group by patient_id order by sum(amount) desc limit 1);

select *from appointments where doctor_id in (select doctor_id from doctors where specialization = 'dermatology');

select month(appointment_date) as appointment_month, monthname(appointment_date) as month_name, count(appointment_id) as total_visits
from appointments group by month(appointment_date), monthname(appointment_date) order by appointment_month;

select admission_id, patient_id, admission_date, discharge_date, datediff(discharge_date, admission_date) as total_stay_days from admissions;

select  record_id, patient_id,diagnosis, date_format(treatment_date, '%d-%m-%Y') as formatted_date from medical_records;

select patient_id, upper(name) as patient_name from patients;

select doctor_id, trim(name) as doctor_name from doctors;

select patient_id,name,coalesce(phone_number, 'Not Available') as phone_number from patients;

select d.doctor_id, d.name,count(distinct a.patient_id) as total_patients, rank() over ( order by count(distinct a.patient_id) desc) as doctor_rank
from doctors d left join medical_records mr on d.doctor_id = mr.doctor_id
left join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.name;

select month(payment_date) as month_number, monthname(payment_date) as month_name,sum(amount) as monthly_revenue, 
sum(sum(amount)) over (order by year(payment_date), month(payment_date)) as cumulative_revenue
from billing where payment_status = 'paid' group by year(payment_date), month(payment_date), monthname(payment_date)
order by year(payment_date), month(payment_date);

select appointment_id, patient_id, doctor_id, appointment_date,
count(*) over (order by appointment_date, appointment_id rows between unbounded preceding and current row) as running_total_appointments
from appointments;

select p.patient_id, p.name,count(mr.record_id) as total_medical_records,
case
when count(mr.record_id) > 5 then 'high'
when count(mr.record_id) between 3 and 5 then 'medium'
else 'low'
end as patient_risk_level
from patients p left join medical_records mr on p.patient_id = mr.patient_id
group by p.patient_id, p.name;

select doctor_id, name, experience_years,
case
when experience_years > 15 then 'senior'
when experience_years between 5 and 15 then 'mid-level'
else 'junior'
end as doctor_category
from doctors;




















