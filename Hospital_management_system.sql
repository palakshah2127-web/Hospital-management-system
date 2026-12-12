create database Hospital_management_system;
use Hospital_management_system


create table Departments
(
department_id int,
department_name varchar(50),
location varchar(50),
dept_contact varchar(15),
primary key (department_id)
);


create table Doctors
(
doctor_id int,
doctor_name varchar(50),
specialization varchar(50),
shifts varchar(50),
department_id int,
primary key (doctor_id),
foreign key (department_id) references Departments
);


create table Patients
(
patient_id int,
patient_name varchar(50),
date_of_birth date,
gender varchar(50),
doctor_id int,
primary key (patient_id),
foreign key (doctor_id) references Doctors
);


create table Room
(
room_id int,
room_type varchar(50),
floor int,
room_charges money,
patient_id int,
primary key (room_id),
foreign key (patient_id) references Patients
);



select * from Departments
select * from Doctors
select * from Patients
select * from Room


insert into Departments values(101,'Cardiology','Block A,Floor 2','9892742644')
insert into Departments values(102,'Neurology','Block B,Floor 2','9581125112')
insert into Departments values(103,'Orthopedics','Block C,Floor 1','9563254867')
insert into Departments values(104,'Pediatrics','Block C,Floor 1','963251436')
insert into Departments values(105,'Dermatology','Block C,Floor 3','9536246760')
insert into Departments values(106,'Gynecology','Block A,Floor 3','8563294265')
insert into Departments values(107,'Oncology','Block C,Floor 2','7569836524')
insert into Departments values(108,'Ophthalmology','Block D,Floor 2','8659426302')
insert into Departments values(109,'ENT','Block D,Floor 1','9652301548')
insert into Departments values(110,'General Medicine','Block D,Floor 3','9236547883')


--update
update Departments set location ='Block B,Floor 3' where department_id=103;



INSERT INTO Doctors VALUES
(201,'Dr. Amit Sharma','Cardiologist','Morning',101),
(202,'Dr. Neha Verma','Neurologist','Evening',102),
(203,'Dr. Rahul Mehta','Orthopedic Surgeon','Morning',103),
(204,'Dr. Priya Nair','Pediatrician','Night',104),
(205,'Dr. Karan Patel','Dermatologist','Morning',105),
(206,'Dr. Sneha Shah','Gynecologist','Evening',106),
(207,'Dr. Arjun Rao','Oncologist','Morning',107),
(208,'Dr. Riya Desai','Ophthalmologist','Night',108),
(209,'Dr. Vikram Joshi','ENT Specialist','Evening',109),
(210,'Dr. Anjali Gupta','General Physician','Morning',110);



INSERT INTO Patients VALUES
(301,'Aarav Shah','2000-05-12','Male',201),
(302,'Isha Patel','1998-08-21','Female',202),
(303,'Rohan Mehta','1985-03-15','Male',203),
(304,'Ananya Desai','2010-11-09','Female',204),
(305,'Vivaan Joshi','1995-06-25','Male',205),
(306,'Meera Nair','1992-01-18','Female',206),
(307,'Kabir Sharma','1980-09-30','Male',207),
(308,'Diya Gupta','2002-12-14','Female',208),
(309,'Aditya Rao','1990-04-07','Male',209),
(310,'Sana Khan','1978-07-19','Female',210);


INSERT INTO Room VALUES
(401,'General Ward',1,1000.00,301),
(402,'Private Room',2,2500.00,302),
(403,'ICU',3,5000.00,303),
(404,'General Ward',1,1000.00,304),
(405,'Semi Private',2,1800.00,305),
(406,'Private Room',3,2500.00,306),
(407,'ICU',3,5000.00,307),
(408,'General Ward',1,1000.00,308),
(409,'Semi Private',2,1800.00,309),
(410,'Private Room',4,2500.00,310);



-- view 
create view V2 as
select
     de.department_id,
    de.department_name,
    de.location,
    d.doctor_id,
    d.doctor_name,
    d.specialization,
    p.patient_id,
    p.patient_name,
    p.date_of_birth,
    p.gender,
    r.room_id,
    r.room_type,
    r.floor,
    r.room_charges
from Room r
join Patients p on r.patient_id = p.patient_id
join Doctors d on p.doctor_id = d.doctor_id
join Departments de on de.department_id = d.department_id


select *  from V2





