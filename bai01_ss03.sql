create database bai01_ss03;
use bai01_ss03;

create table Student (
	student_id varchar(255) primary key,
    student_name varchar(255) not null,
    date_of_birth date,
    email varchar(255) unique
);

insert into Student
values('SV001', 'A', '2006-10-11', 'Aaa@gmail.com'),
('SV002', 'B', '2006-11-11', 'Ab@gmail.com'),
('SV003', 'C', '2006-12-11', 'Ac@gmail.com');

select *from Student;

select student_id, student_name from Student;

