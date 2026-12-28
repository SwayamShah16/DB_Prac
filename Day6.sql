-- Views
create or replace view emp_salary_view
as
    select id,fname,salary from emp;

select * from emp_salary_view;

-- User Defined Function
create or replace function get_avg_sal(did int)
return number
is
    avg_sal number;

begin
    select avg(salary) into avg_sal from emp where dept=did;
    return avg_sal;
end;

select get_avg_sal(2) from emp;


craete or replace function sqr(num int)
return number
is
    sqr number;
begin
    sqr = num * num;
    return sqr;
end;

select sqr(5) from dual; 
