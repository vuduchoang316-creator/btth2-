use btth1;

create table teacher (
	teacher_id varchar(5) primary key ,
    full_name varchar(100) not null ,
    salary decimal(10,2) not null check(salary > 0)
);

create table courses (
	course_id varchar(5) primary key ,
    course_name varchar(100) not null unique,
    teacher_id varchar(5),
    credits int check (credits > 0) not null,
    tuition_fee decimal(10,2) check(tuition_fee > 0) not null,
    foreign key (teacher_id) references teacher (teacher_id)
);

create table students (
	student_id varchar(5) primary key,
    full_name varchar(100) not null,
    date_of_birth date not null,
    gender enum('Nam','Nữ')
);

create table enrollments (
	id int primary key auto_increment,
    student_id varchar(5) ,
    course_id varchar(5) ,
    dates date not null,
    score int ,
    foreign key (student_id) references students (student_id),
    foreign key (course_id) references courses (course_id)
); 

-- 2
insert into teacher (teacher_id, full_name, salary) values
('TC001','Ngọ Văn Quý',50000000),
('TC002','Nguyễn Thị Thơm',15000000),
('TC003','Trần Thanh Bình',18000000);

insert into courses (course_id, course_name, teacher_id, credits, tuition_fee) values
('C001','IT','TC001',3,900000),
('C002','Lập trình Java','TC002',3,900000),
('C003','Mạng máy tính','TC003',2,600000),
('C004','Hệ điều hành','TC001',3,900000),
('C005','Phân tích thiết kế HTTT','TC002',2,600000),
('C006','Trí tuệ nhân tạo',NULL,3,900000);

insert into students (student_id, full_name, date_of_birth, gender) values
('SV001','Nguyễn Văn A','2003-01-01','Nam'),
('SV002','Trần Thị B','2003-02-02','Nữ'),
('SV003','Lê Văn C','2003-03-03','Nam'),
('SV004','Phạm Thị D','2003-04-04','Nữ'),
('SV005','Hoàng Văn E','2003-05-05','Nam'),
('SV006','Đặng Thị F','2003-06-06','Nữ'),
('SV007','Bùi Văn G','2003-07-07','Nam'),
('SV008','Nguyễn Thị H','2003-08-08','Nữ'),
('SV009','Trần Văn I','2003-09-09','Nam'),
('SV010','Lý Thị K','2003-10-10','Nữ');

insert into enrollments (student_id, course_id, dates, score) values
('SV001','C001','2024-01-10',85),
('SV002','C001','2024-01-10',78),
('SV003','C002','2024-01-11',90),
('SV004','C002','2024-01-11',NULL), 
('SV005','C003','2024-01-12',67),
('SV006','C003','2024-01-12',75),
('SV007','C004','2024-01-13',88),
('SV008','C004','2024-01-13',92),
('SV009','C005','2024-01-14',NULL), 
('SV010','C005','2024-01-14',80),
('SV001','C006','2024-01-15',70),
('SV002','C003','2024-01-15',60),
('SV003','C004','2024-01-16',85),
('SV004','C005','2024-01-16',77),
('SV005','C001','2024-01-17',82);

select  
c.course_name,
t.full_name 
from courses c
inner join teacher t
on c.teacher_id = t.teacher_id;

select 
full_name,
date_of_birth
from students 
where year(date_of_birth) = 2005;

select 
s.full_name,
s.student_id,
e.score
from enrollments e 
inner join students s
on e.student_id = s.student_id
inner join courses c
on c.course_id = e.course_id 
where c.course_name = 'Lập trình web' 
order by score desc ;

select 
s.full_name ,
c.course_name ,
t.full_name 
from students s
inner join enrollments e
on e.student_id = s.student_id 
inner join courses c
on c.course_id = e.course_id 
inner join teacher t 
on t.teacher_id = c.teacher_id ;


 