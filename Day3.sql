-- Integrity Constraints
  
alter table emp add constraint fk foriegn key (dept) references dept(did); 

-- Clauses
  
select salary from emp order by salary desc fetch first 3 rows only;

select dept,avg(salary) from emp group by dept order by avg(salary) desc;

select dept,min(salary),max(salary) from emp group by dept;

select dept,avg(salary) from emp group by dept having avg(salary)>75000;

