create database HR;

use HR;
create table departments(
 dept_id int primary key,
 dept_name varchar(50)
);

insert into departments (dept_id,dept_name) 
values(1,"hr"),
(2,"IT"),
(3,"Finance"),
(4,"Salas"),
(5,"Marketing");
create table managers(
 id int not null,
 manager_name varchar(100),
 department_id int,
 foreign key(department_id) references departments(dept_id)
 );

insert into managers (id,manager_name,department_id)
values(1,"Ramesh Kumar" ,1),
(2, "Sanjay Mehta",2),
(3, "Anita Sharma",3),
(4, "Sontu Sharma",4);

create table employees(
 name varchar(100) NOT NULL,
 salary int ,
 joining_date date not null,
 dept_id int,
 foreign key(dept_id) references departments(dept_id),
 manager_id int 
);
insert into employees(name,salart,joining_date,dept_id,manager_id)
values("Riya Verma",72000,2022-08-02,2,1),
("John Doe",45000,2023-06-15,1),
("Meera Gupta",45000,2021-03-20,3),
("Arjun Patel",50000,2024-01-04,4,1),
("Simran Kaur",50000,2022-11-19,5,4),
("Rahul Jain",47000,2023-02-22,1,3);

