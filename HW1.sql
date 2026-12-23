
create table books (id int,title varchar2(30),author varchar2(20),price int,publishyear int);

alter table books add PublicationYear int;

alter table books modify price decimal(10,2);

insert all
into books values(1,'Ikigai','James',200,1989,1950)
into books values(2,'Harry Potter','JK Rowling',200,1989,1950)
into books values(3,'Lord of Rings','Sam',200,1989,1950)
into books values(123,'James Bond','Ruskin',200,1989,1950)
into books values(456,'Ikigai','James',200,1989,1950)
select * from dual;

update books set price = 30 where id=123;

delete from books where id=456;

select * from books;

select price,publishyear from books;

select title,author,publicationyear from books;

alter table books rename column author to BookAuthor;

alter table books drop column publicationyear;

truncate table books;
