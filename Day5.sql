-- Subquery
select * from emp where dept=(select did from dept where dname='Sales');

select fname from emp where salary=(select max(salary) from emp);

-- Trigger
create table backup(id int primary key,name varchar2(30),salary decimal);

create or replace trigger backup_emp
after insert on emp
for each row
begin
    insert into backup values(:new.id,:new.fname,:new.salary);
    dbms_output.put_line('backup');
end;

insert into emp values(5,'Ritam','Samanta',2,50000);

select * from backup;
