drop database bai03_ss03;
create database bai03_ss03;
use bai03_ss03;

create table Subject (
	subject_id int primary key,
    subject_name varchar(255) not null,
    credits int check(credits > 0)
);

insert into Subject
values(1, 'A', 3),
(2, 'B', 2),
(3, 'C', 4),
(4, 'D', 3);

update Subject
set credits = 3
where subject_id = 2;

update Subject
set subject_name = 'toan'
where subject_id = 1;

select *from Subject;

