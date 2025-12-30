
CREATE DATABASE btth;
use btth;

create table Student (
	student_id varchar(10) primary key,
    student_name varchar(30) not null,
    email varchar(30) unique,
    phone int not null
);

create table Course(
	course_id varchar(10) primary key,
    course_name varchar(30) not null,
    credit int check(credit > 0) 
);

create table Enrollment (
	student_id varchar(10),
    course_id varchar(10),
	gradle decimal default(0) ,
    primary key(student_id,course_id),
    foreign key(student_id) references Student(student_id),
    foreign key(course_id) references Course(course_id)
);

INSERT INTO Student (student_id, student_name, email, phone)
VALUES('ST01', 'Nguyen Van A', 'a@gmail.com', '0987654321'),
('ST02', 'Nguyen Van B', 'b@gmail.com', '0987654322'),
('ST03', 'Nguyen Van C', 'c@gmail.com', '0987654323'),
('ST04', 'Nguyen Van D', 'd@gmail.com', '0987654324'),
('ST05', 'Nguyen Van E', 'e@gmail.com', '0987654325');

INSERT INTO Course (course_id, course_name, credit)
VALUE ('CS01', 'Lap trinh C', 3),
('CS02', 'Lap trinh C', 3),
('CS03', 'Lap trinh Web', 2),
('CS04', 'Lap trinh Mang', 3),
('CS05', 'Lap trinh Python', 5);

INSERT INTO Erollment( student_id, course_id, gradle)
VALUE ('ST01', 'CS01', 7),
('ST02', 'CS03', 7),
('ST03', 'CS04', 7),
('ST04', 'CS05', 7),
('ST05', 'CS02', 7);
 
UPDATE Erollment SET gradle = 9 WHERE student_id = 'ST02' AND course_id = 'CS03';
SELECT  student_name, email, phone FROM Student




    