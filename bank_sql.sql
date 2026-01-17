create database Bank;
use Bank;
create table customer(
   id int ,
   name varchar(50),
   email varchar(100),
   phone_no bigint
);
insert INTO customer values(1, "Aman Singh" ,"aman@gmail.com", 993345241);
insert INTO customer values(2, "Priya Sharma" ,"oriya@gmail.com", 215154125);
insert INTO customer values(3, "Karan Patel" ,"karan@gmail.com", 993847552);
select * from customer;

create table accounts(
   acc_id int,
   acc_type varchar(100),
   balance int
);
insert INTO accounts values(1, "savings" , 12000);
insert INTO accounts values(2, "current" ,50000);
insert INTO accounts values(3, "savings" , 100);
select * from accounts;

create table transactions(
    acc_id int,
    tx_data varchar(50),
    amount int ,
    tx_type varchar(50),
    status varchar(50)
);

insert INTO transactions values(1, "now" , 12000,"debit", "successful");
insert INTO transactions values(2, "now" ,50000,"debit", "successful");
insert INTO transactions values(3, "now" , 100,"credit", "successful");
select * from transactions;