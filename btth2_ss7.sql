create database btth2_ss7;
use btth2_ss7;

create table students (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    class_id char(2), 
    score decimal(10,0) check (score between 0 and 10)
);

insert into students(full_name, class_id, score)
values 	
	('Nguyen Van A', 'A1', 8),
	('Tran Thi B', 'A1', 9),
	('Le Van C', 'A2', 5),
	('Pham Thi D', 'A2', 6),
	('Hoang Van E', 'A3', 10);
    
select *
from students
where score > (
	select avg(score)
    from students
);

select class_id, avg(score) as avg_score
from students
group by class_id
having avg_score > (
	select avg(score) * 1.2
    from students
);