create database Hospital;
use Hospital;
 create table patients(
   patient_id int primary key,
   name_ varchar(100),
   age int ,
   gender varchar(50) not null
 );
 
 insert into patients(patient_id,name_,age,gender)
 values(1,"Ravi Kumar",45,"Male"),
 (2,"Neha Gupta",30,"Female"),
 (3,"Amit Verma",60,"Male"),
 (4,"Sonali Singh",25,"Female");
 select * from patients;
 
 create table doctors(
   doctor_id int primary key,
   name_ varchar(100),
   speciality varchar(100) not null
 );
 insert into doctors(doctor_id,name_,speciality)
 values(1,"Dr. Rakesh", "Cardiology"),
 (2,"Dr. Meena", "Dermatology"),
 (3,"Dr. Arun","Orthopedics"),
 (4,"Dr.Neelam","ENT");
 select * from doctors;
 
 create table appointments(
   appt_id int primary key,
   patient_id int ,
   foreign key(patient_id) references patients(patient_id),
   doctor_id int,
   foreign key(doctor_id) references doctors(doctor_id),
   appt_date date,
   status_ varchar(50)
 );
 insert into appointments(appt_id,patient_id,doctor_id,appt_date,status_)
 values(1,1,1,"2024-02-10","completed"),
 (2,2,2,"2024-03-02","pending"),
 (3,3,3,"2024-01-15","completed"),
 (4,4,4,"2024-03-05","pending"),
 (5,2,1,"2024-03-08","completed");
   select * from appointments;
 
 