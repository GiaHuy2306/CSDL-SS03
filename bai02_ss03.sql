drop database bai02_ss03;
create database bai02_ss03;
use bai02_ss03;

create table Student (
	student_id varchar(255) primary key,
    student_name varchar(255) not null,
    date_of_birth date,
    email varchar(255) unique
);

insert into Student
values('SV001', 'A', '2006-10-11', 'Aaa@gmail.com'),
('SV002', 'B', '2006-11-11', 'Ab@gmail.com'),
('SV003', 'C', '2006-12-11', 'Ac@gmail.com'),
('SV005', 'D', '2006-12-11', 'DDD@gmail.com');

update Student
set email = 'Ccc@gmail.com'
where student_id = 'SV003';

update Student
set date_of_birth = '2006-09-09'
where student_id = 'SV002';

delete from Student
where student_id = 'SV005';

select *from Student;

