create database db;
use emp;

create table emp(id int,f_name varchar2(30),l_name varchar2(30),dept varchar2(30),salary int,age int);

desc emp;
alter table emp add address varchar2(50);

alter table emp modify salary decimal(10,2);

insert all 
into emp values(1,'Tom','Doe','IT',25000.00,21,'Mumbai')
into emp values(2,'Jerry','Doe','IT',50000.00,21,'Goa')
into emp values(123,'Harry','Doe','Man',5000.00,21,'Diu')
into emp values(456,'Ron','Doe','IT',75000.00,21,'Bali')
select * from dual;

select * from emp;

update emp set salary = 60000 where id=123;

delete from emp where id =456;

select f_name,l_name from emp where dept='IT';

select salary from emp;

select f_name,l_name,age from emp;

select f_name,salary from emp;

alter table emp rename column id to eid;

alter table emp drop column address; 

select * from emp;

truncate table emp;
