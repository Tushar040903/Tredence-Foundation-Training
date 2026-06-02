-- DDL (Data Definition Langage)
-- SHOW DATABASES
create database if not exists demo1;

-- drop database demo1;

USE demo1;

-- creating new table
create table if not exists users(
u_id integer primary key not null,
name varchar(255),
email varchar(255) unique,
password varchar(255),
ph_num varchar(255) unique,
salary integer 
);

-- drop the table
-- drop table users;

-- Alter commands(used to add, modify, delete columns from a table)
-- add a column
ALTER TABLE users add column address varchar(255) not null;

-- drop an existing column
alter table users drop column address;

-- add multiple columns
alter table users add column (address varchar(255), gender varchar(10));

-- rename a column
alter table users rename column u_id to user_id, rename column ph_num to phone_no;

-- drop colums and add it to different position
alter table users drop column salary;
alter table users add column salary decimal(7, 2) after name;

-- change the column position without readding it
alter table users modify gender varchar(10) after phone_no;

-- change column position to first column
alter table users modify name varchar(255) first;
alter table users modify user_id varchar(255) first;

-- change column datatype
alter table users modify user_id varchar(100);

-- view the structure of table
desc users;
show create table users; -- detailed table description

-- index management (create, show, drop)
create index idx_name on users(name); 
show index from users;
drop index idx_name on users;

alter table users add unique (email);  -- ensures all the record are unique

-- constraints : rules and conditions applied to the table columns
-- [it ensure data integrity and data accuarcy of databases]

# PRIMARY KEY (unique and not null)
# not null
# default
# check (check for specific conditions)
# foreign key
# unique
# auto increment

-- add constraint default after table creation
alter table users modify password varchar(255) default 'password';

-- create another table customer
create table if not exists customer (
	customer_id int auto_increment primary key not null,
    email varchar(100) unique not null,
    age int check (age >= 18),
    country varchar(100) default 'india'
);

-- add the foreign key column
alter table customer add user_id int;

ALTER TABLE users 
MODIFY user_id INT;


-- add foreign key constraint
alter table customer add constraint FK_customer_user
foreign key (user_id)
references users(user_id)
on delete cascade
on update cascade;

DESC customer;
DESC users;

-- DML (Data Manipulation Language)

INSERT INTO users VALUES 
(100,'David',89000.00,'david123@gmail.com','passw123','+965124282','M','#134,2nd street,London');

INSERT INTO users VALUES
(101,'Mike',87000.00,'mike1123@gmail.com','pwwd2431','+9532435243','M','#7654, 7th avenuer, edinburgh'),
(102,'Angela',79000.00,'angel2765@gmail.com','an134','+82351831','F','#98732,scotland');

INSERT INTO users VALUES
(103,'sophia',82000.00,'sophia9345@gmail.com','pass15234','+9575641243','F','132 new york'),
(104,'Patrick',93243.00,'patrick@gmail.com','pas16f03','+846324','M','#632,england');

select * from users;

-- using where clause
select * from users where gender='F';
select * from users where name='sophia';
select * from users where salary > 80000 limit 2;

select user_id, name as emp_name, salary from users;

-- display all details of user_id 101 and 103
select * from users where user_id = 101 or user_id = 103;
-- alernate
select * from users where user_id in (101, 102, 104);

-- sort
select * from users order by salary desc;

-- select all males in desc order by salary
select * from users where gender = 'M' order by salary desc;


-- total salary of all users in the db
select sum(salary) as total_salary from users;
select round(sum(salary), 0) as total_salary from users;

-- average salary
select avg(salary) as total_salary from users;

-- total no of users
select count(user_id) as total_users from users;

-- lowest salary user
select * from users order by salary asc limit 1;

select distinct(user_id) as di_user_id from users;

select count(distinct user_id) as di_user_id from users;

-- average salary of both men and women
select gender, round(avg(salary)) as avg_sal from users group by gender;

-- update command
update users set email = "patrick555@outlook.com" where email = "patrick@gmail.com";
select * from users;

update users set password = "12345", address = 'edinburgh' where password ='passw123' and address = '#134,2nd street,London';










