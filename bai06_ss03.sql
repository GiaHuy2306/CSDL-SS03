drop database bai05_ss03;
create database bai05_ss03;
use bai05_ss03;

create table Student (
	student_id varchar(255) primary key,
    student_name varchar(255) not null,
    date_of_birth date,
    email varchar(255) unique
);

create table Subject (
	subject_id varchar(255) primary key,
    subject_name varchar(255) not null,
    credits int check(credits > 0)
);

create table Enrollment (
	student_id varchar(255),
    subject_id varchar(255),
    enroll_date date,
    
    primary key (student_id, subject_id),
    foreign key(student_id) references Student(student_id),
    foreign key(subject_id) references Subject(subject_id)
);

create table Score (
	student_id varchar(255),
    subject_id varchar(255),
    mid_score decimal(4,2) check(mid_score >=0 and mid_score <= 10),
    final_score decimal(4,2) check(final_score >=0 and final_score <= 10),
    
    primary key(student_id, subject_id),
    foreign key (student_id) references Student(student_id),
    foreign key (subject_id) references Subject(subject_id)
);

insert into Student
values('SV001', 'A', '2006-10-11', 'Aaa@gmail.com'),
('SV002', 'B', '2006-11-11', 'Ab@gmail.com'),
('SV003', 'C', '2006-12-11', 'Ac@gmail.com'),
('SV005', 'D', '2006-12-11', 'DDD@gmail.com');

insert into Subject
values('SJ001', 'A', 3),
('SJ002', 'B', 2),
('SJ003', 'C', 4),
('SJ004', 'D', 3);

insert into Enrollment
values ('SV001', 'SJ002', '2025-12-29'),
('SV002', 'SJ004', '2025-12-28');

insert into Score
values('SV001', 'SJ001', 8, 9),
('SV002', 'SJ002', 6, 7),
('SV003', 'SJ003', 8, 8);

insert into Student
values('SV010', 'NewStudent', '2005-05-05', 'new@gmail.com');

insert into Score
values('SV010', 'SJ001', 10, 10);

update Score
set final_score = 9
where student_id = 'SV010' and subject_id = 'SJ001';

delete from Enrollment
where student_id = 'SV010' and subject_id = 'SJ002';

select *from Student where student_id = 'SV001';
select *from Score where student_id = 'SV001';

