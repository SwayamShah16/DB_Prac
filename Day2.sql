
create table emp(id int primary key,fname varchar2(30),lname varchar2(30),dept int,salary decimal(10,2)); 

create table dept(did int primary key,dname varchar2(30));

alter table emp add constraint fk foreign key (dept) references dept(did);

insert into dept values (1,'IT');
insert into emp values(1,'Sam','Shah',1,70000);

update emp set salary=80000 where id=1;

insert all 
into dept values(2,'Sales')
into dept values(3,'HR')
select * from dual;

insert all 
into emp values(2,'Ayush','Mandal',2,75000)
into emp values(3,'Vinayak','Singh',3,95000)
select * from dual;

delete from emp where id=3;
delete from dept where did=3;

select fname,lname from emp;
