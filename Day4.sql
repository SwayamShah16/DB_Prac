-- Join
select * from emp inner join dept on emp.dept = dept.did;

select * from emp left join dept on emp.dept = dept.did;

select e1.fname as ename,e2.fname as mname from emp e1 inner join emp e2 on e1.id = e2.id;

-- Procedure
create or replace procedure add_emp(id in int,fname in varchar,lname in varchar,dep in int,salary in decimal)
is
begin
    insert into emp values(id,fname,lname,dep,salary);
    dbms_output.put_line('Added');
end;

begin
    add_emp(4,'mandip','yadav',2,25000);
end;
