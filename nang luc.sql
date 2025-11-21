create database Training_Management;
use Training_Management;
create table course(
course_id char(10) primary key,
course_name varchar(100) unique,
category varchar(100),
start_date date,
end_date date,
fee int
);
create table student(
student_id char(10) primary key,
student_full_name varchar(150) not null,
student_email varchar(255) unique,
student_phone varchar(15) unique,
student_dob date,
gender enum('male','female','other')
);
create table Enrollment(
enrollment_id int primary key auto_increment,
student_id char(10),
course_id char(10),
foreign key(student_id) references student(student_id),
foreign key(course_id) references course(course_id),
enroll_date date,
enrollment_status  enum('Confirmed','Cancelled','Pending'),
slot_count int not null default(1)
);
create table Payment(
payment_id int primary key auto_increment,
enrollment_id int,
foreign key(enrollment_id) references Enrollment(enrollment_id),
payment_method enum('Credit Card','Bank Transfer','Cash'),
payment_amount float,
payment_date date,
payment_status enum('Success','Failed','Pending')
);
insert into course(course_id,course_name,category,start_date,end_date,fee)
values
('c001','toán','đạo hàm','2025-9-9','2025-11-9','1500000'),
('c002','văn','nghị luận','2025-9-10','2025-12-11','1300000'),
('c003','anh','giao tiếp','2025-9-11','2026-2-1','2000000'),
('c004','sử','chiến tranh thế giớ 2','2025-9-12','2025-12-11','1000000'),
('c005','kinh tế vĩ mô','cung cầu','2025-9-12','2025-12-11','100000');
insert into student(student_id,student_full_name,student_email,student_phone,student_dob,gender)
values 
('s001','nguyễn văn a','a@gmail.com','09123251','2007-5-22','male'),
('s002','nguyễn văn b','b@gmail.com','09124566','2007-6-2','female'),
('s003','nguyễn văn c','c@gmail.com','09125235','2007-7-12','male'),
('s004','nguyễn văn d','đ@gmail.com','09122356','2007-2-23','female'),
('s005','nguyễn văn e','e@gmail.com','09128768','2007-1-20','male');
insert into Enrollment(student_id,course_id,enroll_date,enrollment_status,slot_count)
values
('S001','C001','2025-01-01','Confirmed',1),
('S002','C002','2025-02-06','Pending',2),
('S003','C003','2025-02-06','Cancelled',1),
('S004','C004','2025-01-20','Confirmed',3),
('S005','C005','2025-02-15','Pending',2);
select * from payment;
set sql_safe_updates=0;
update Payment
Set payment_status = case
when payment_amount > 0 and payment_method = 'Credit Card' then 'Success'
when payment_method = 'Bank Transfer' and payment_amount < 100 then 'Pending'
else payment_status 
end
where payment_date < CURRENT_DATE ();
select student_id,student_full_name,student_email, student_dob, gender from student 
order by student_full_name asc;
select course_id,course_name,category from course order by fee desc;
select s.student_id,s.student_full_name,c.course_name,e.enrollment_status from Student s
join Enrollment e on S.student_id = E.student_id
join Course c on E.course_id = C.course_id
where e.enrollment_status = 'Cancelled';
select e.course_id,e.student_id,c.course_name,e.slot_count
from Enrollment e
join Course c on e.course_id = c.course_id
where e.enrollment_status = 'Confirmed'
order by e.slot_count desc;
select c.course_id,s.student_full_name,c.course_name,e.slot_count
from Enrollment e
join Student s on e.student_id = s.student_id
join Course c on e.course_id = c.course_id
where e.slot_count between 2 and 3
order by S.student_full_name asc;
select s.student_id, s.student_full_name
from Student s
join Enrollment e on s.student_id = e.student_id
join Payment p on e.enrollment_id = p.enrollment_id
where slot_count >= 2 and p.payment_status = 'Pending';
select s.student_id, s.student_full_name, p.payment_amount from Student s
join Enrollment e on s.student_id = e.student_id
join Payment p on e.enrollment_id = p.enrollment_id
where p.payment_status = 'Success';
select s.student_id,s.student_full_name,s.student_email,s.student_phone,s.student_dob,s.gender
from Student s
join Enrollment e on s.student_id = e.student_id
where e.slot_count > 1
order by e.slot_count desc
limit 5;
select c.course_id,c.course_name,c.category,c.start_date,c.end_date,c.fee,
COUNT(e.enrollment_id) as total_enrollments from Course c
join Enrollment e on C.course_id = E.course_id
group by c.course_id, c.course_name
order by total_enrollments desc
limit 1;
select s.student_id,s.student_full_name,s.student_email,s.student_phone,s.student_dob,s.gender
from Student s
join Enrollment e on S.student_id = E.student_id
join Payment p on e.enrollment_id = p.enrollment_id
where year(s.student_dob) < 2000 and p.payment_status = 'Success';