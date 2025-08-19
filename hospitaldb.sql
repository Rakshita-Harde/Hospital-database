create database HospitalDB;
use HospitalDB;

create table Patients (patient_id int not null primary key ,
                       patient_name varchar (30),
					   gender char check (gender in ('M','F')),
                       dob date ,
					   city varchar (20) ,
                       state varchar (30) ,
					   phone varchar(11) ,
                       blood_group varchar(10) );
                       
create table Departments (dept_id int primary key,
                          dept_name varchar(20) UNIQUE,
						  location  varchar (50) );                     
  
  create table Doctors (doctor_id int primary key ,
                        doctor_name varchar(30) ,
						specialization varchar(30),
						phone varchar(11),
                        dept_id int ,
                        foreign key (dept_id) references Departments(dept_id));
                        
  create table Rooms (room_id int primary key ,
			         room_type varchar(10) ,
                     check (room_type in ('General','Semi-Private','Private','ICU') ),
                     daily_rate decimal ,
					 status varchar(10),
                     check(status in  ('Available','Occupied')));   
                     
 create table Admissions (admission_id int primary key,
                          patient_id int ,
                          foreign key(patient_id) references Patients(patient_id),
                          room_id int ,
                          foreign key(room_id) references Rooms(room_id),
                          admit_date DATE,
                          discharge_date DATE NULL ,
                          admitting_doctor_id int,
                          foreign key(admitting_doctor_id) references Doctors(doctor_id),
                          diagnosis varchar(20));
                          
 create table  Appointments (appointment_id int primary key,
							patient_id int ,
                            foreign key(patient_id) references Patients(patient_id),
                            doctor_id int,
                            foreign key(doctor_id) references Doctors(doctor_id),
                            appointment_date DATE,
                            status varchar(20) ,
                            check (status in ('Scheduled','Completed','Cancelled')),
							reason  varchar(50));  
                            
 create table   Medications (med_id int primary key ,
                             med_name varchar(40) UNIQUE,
                             category varchar(30),
                             unit_price DECIMAL(10,2),
							 is_active BOOLEAN);   
                             
 create table   Prescriptions (prescription_id int primary key,
                               appointment_id int , 
                               foreign key(appointment_id) references Appointments(appointment_id),
                               med_id int ,
                               foreign key (med_id) references  Medications(med_id),  
                               dosage varchar(20),
                               frequency varchar(20),
                               days INT );
                               
 create table   LabTests (test_id int primary key,
						  test_name varchar(20) UNIQUE,
                          category varchar (20),
                          base_price DECIMAL(10,2)  );
                          
 create table LabResults ( result_id int primary key ,
                           appointment_id int ,
                           foreign key(appointment_id) references Appointments(appointment_id),
                           test_id int , 
                           foreign key (test_id) references LabTests (test_id),
                           result_value varchar (20),
                            result_date DATE,
                            status varchar(20),
                            check (status in ('Normal' , 'Abnormal')  ));
                            
 create table Bills ( bill_id int primary key,
                     patient_id int,
                     bill_date date,
                      bill_type varchar(10),
                     total_amount decimal(10,2),
					check (bill_type in ('opd','ipd')),
					foreign key (patient_id) references patients(patient_id));

 create table payments (payment_id int primary key,
                        bill_id int ,
                        payment_date date ,
                        payment_method varchar(20),
						amount_paid decimal(10,2) ,
                        check (payment_method in ('cash','card','upi','insurance')),
                        foreign key (bill_id) references Bills(bill_id));                    
                     
  insert into patients (patient_id, patient_name, gender, dob, city, state, phone, blood_group) values
(1,'arjun sharma','m','1990-05-12','delhi','delhi','9876543210','a+'),
(2,'priya patel','f','1992-11-08','ahmedabad','gujarat','9876501234','b+'),
(3,'rahul verma','m','1988-03-21','lucknow','uttar pradesh','9812345678','o+'),
(4,'neha singh','f','1995-07-19','jaipur','rajasthan','9898989898','ab+'),
(5,'amit kumar','m','1987-02-10','patna','bihar','9123456789','a-'),
(6,'sneha reddy','f','1993-12-25','hyderabad','telangana','9001234567','b-'),
(7,'vivek nair','m','1991-06-30','kochi','kerala','9447001122','o-'),
(8,'anita das','f','1994-04-14','kolkata','west bengal','9831009876','a+'),
(9,'manoj mehta','m','1986-09-02','mumbai','maharashtra','9822003344','b+'),
(10,'kavita joshi','f','1997-01-05','dehradun','uttarakhand','8976543210','o+'),
(11,'alok yadav','m','1990-08-18','kanpur','uttar pradesh','9312345678','ab-'),
(12,'pallavi naik','f','1996-02-22','pune','maharashtra','9822456789','b+'),
(13,'deepak singh','m','1985-10-10','varanasi','uttar pradesh','9555123456','a+'),
(14,'swati gupta','f','1999-03-29','bhopal','madhya pradesh','9753123456','o+'),
(15,'nilesh desai','m','1984-12-01','surat','gujarat','9900990099','ab+'),
(16,'radhika menon','f','1992-07-07','trivandrum','kerala','9447011223','b-'),
(17,'sanjay kumar','m','1989-11-15','chennai','tamil nadu','9841012345','a-'),
(18,'pooja mishra','f','1995-09-09','gwalior','madhya pradesh','9755123456','o-'),
(19,'arvind kumar','m','1993-04-11','noida','uttar pradesh','9311445566','b+'),
(20,'meenakshi iyer','f','1998-06-18','chennai','tamil nadu','9841022334','a+');

insert into departments (dept_id, dept_name, location) values
(1, 'cardiology', 'building a'),
(2, 'neurology', 'building b'),
(3, 'orthopedics', 'building c'),
(4, 'pediatrics', 'building a'),
(5, 'gynecology', 'building b'),
(6, 'dermatology', 'building c'),
(7, 'ent', 'building a'),
(8, 'radiology', 'building b'),
(9, 'urology', 'building c'),
(10, 'nephrology', 'building a'),
(11, 'oncology', 'building b'),
(12, 'gastroenterology', 'building c'),
(13, 'endocrinology', 'building a'),
(14, 'psychiatry', 'building b'),
(15, 'pulmonology', 'building c'),
(16, 'dentistry', 'building a'),
(17, 'hematology', 'building b'),
(18, 'immunology', 'building c'),
(19, 'general medicine', 'building a'),
(20, 'emergency', 'building b');

insert into doctors (doctor_id, doctor_name, specialization, dept_id, phone) values
(1,'dr. rajesh sharma','cardiology',1,'9811111111'),
(2,'dr. anita patel','neurology',2,'9822222222'),
(3,'dr. vikram singh','orthopedics',3,'9833333333'),
(4,'dr. poonam reddy','gynecology',4,'9844444444'),
(5,'dr. manish verma','pediatrics',5,'9855555555'),
(6,'dr. kavita joshi','dermatology',6,'9866666666'),
(7,'dr. arun kumar','general medicine',7,'9877777777'),
(8,'dr. sneha nair','ent',8,'9888888888'),
(9,'dr. rahul mehta','ophthalmology',9,'9899999999'),
(10,'dr. priya iyer','psychiatry',10,'9900000000'),
(11,'dr. sandeep gupta','cardiology',1,'9911111111'),
(12,'dr. ritu das','neurology',2,'9922222222'),
(13,'dr. neeraj yadav','orthopedics',3,'9933333333'),
(14,'dr. swati menon','gynecology',4,'9944444444'),
(15,'dr. amit desai','pediatrics',5,'9955555555'),
(16,'dr. pooja mishra','dermatology',6,'9966666666'),
(17,'dr. vijay kumar','general medicine',7,'9977777777'),
(18,'dr. anjali sharma','ent',8,'9988888888'),
(19,'dr. manoj nair','ophthalmology',9,'9999999999'),
(20,'dr. rekha singh','psychiatry',10,'9123456780');

ALTER TABLE rooms MODIFY COLUMN room_type varchar(20);
                   
insert into rooms (room_id, room_type, daily_rate, status) values
(1, 'general', 500.00, 'available'),
(2, 'general', 500.00, 'occupied'),
(3, 'general', 550.00, 'available'),
(4, 'semi-private', 1200.00, 'occupied'),
(5, 'semi-private', 1250.00, 'available'),
(6, 'semi-private', 1300.00, 'occupied'),
(7, 'private', 2500.00, 'available'),
(8, 'private', 2600.00, 'occupied'),
(9, 'private', 2700.00, 'available'),
(10, 'icu', 5000.00, 'occupied'),
(11, 'icu', 5200.00, 'available'),
(12, 'icu', 5500.00, 'occupied'),
(13, 'general', 600.00, 'available'),
(14, 'semi-private', 1350.00, 'available'),
(15, 'private', 2800.00, 'occupied'),
(16, 'general', 650.00, 'occupied'),
(17, 'icu', 5300.00, 'available'),
(18, 'semi-private', 1400.00, 'occupied'),
(19, 'private', 3000.00, 'available'),
(20, 'general', 700.00, 'available');

insert into admissions (admission_id, patient_id, room_id, admit_date, discharge_date, admitting_doctor_id, diagnosis) values
(1, 1, 3, '2025-01-02', '2025-01-05', 2, 'fever'),
(2, 2, 5, '2025-01-03', '2025-01-08', 4, 'fracture'),
(3, 3, 7, '2025-01-04', null, 5, 'pneumonia'),
(4, 4, 10, '2025-01-05', null, 3, 'heart issue'),
(5, 5, 2, '2025-01-06', '2025-01-10', 1, 'typhoid'),
(6, 6, 8, '2025-01-07', '2025-01-11', 6, 'asthma'),
(7, 7, 12, '2025-01-08', null, 7, 'kidney stone'),
(8, 8, 14, '2025-01-09', '2025-01-12', 2, 'dengue'),
(9, 9, 15, '2025-01-10', null, 8, 'accident'),
(10, 10, 19, '2025-01-11', '2025-01-14', 3, 'appendix'),
(11, 11, 4, '2025-01-12', null, 1, 'malaria'),
(12, 12, 6, '2025-01-13', '2025-01-16', 5, 'migraine'),
(13, 13, 9, '2025-01-14', '2025-01-18', 6, 'jaundice'),
(14, 14, 11, '2025-01-15', null, 2, 'covid'),
(15, 15, 13, '2025-01-16', '2025-01-19', 4, 'tb'),
(16, 16, 16, '2025-01-17', '2025-01-20', 7, 'arthritis'),
(17, 17, 18, '2025-01-18', null, 3, 'stroke'),
(18, 18, 20, '2025-01-19', '2025-01-21', 8, 'hernia'),
(19, 19, 1, '2025-01-20', null, 1, 'ulcer'),
(20, 20, 17, '2025-01-21', '2025-01-23', 6, 'cholera');

alter table appointments
drop constraint appointments_chk_1;  

alter table appointments
add constraint chk_status check (status in ('scheduled','completed','cancelled'));

insert into appointments (appointment_id, patient_id, doctor_id, appointment_date, status, reason) values
(1, 1, 1, '2025-01-02', 'scheduled', 'routine checkup'),
(2, 2, 3, '2025-01-03', 'completed', 'back pain'),
(3, 3, 5, '2025-01-04', 'cancelled', 'fever'),
(4, 4, 7, '2025-01-05', 'scheduled', 'skin rash'),
(5, 5, 2, '2025-01-06', 'completed', 'allergy'),
(6, 6, 4, '2025-01-07', 'scheduled', 'diabetes follow-up'),
(7, 7, 6, '2025-01-08', 'completed', 'headache'),
(8, 8, 8, '2025-01-09', 'scheduled', 'tooth pain'),
(9, 9, 1, '2025-01-10', 'completed', 'stomach ache'),
(10, 10, 3, '2025-01-11', 'cancelled', 'bp issue'),
(11, 11, 5, '2025-01-12', 'scheduled', 'eye checkup'),
(12, 12, 7, '2025-01-13', 'completed', 'ear pain'),
(13, 13, 2, '2025-01-14', 'scheduled', 'routine visit'),
(14, 14, 4, '2025-01-15', 'completed', 'injury follow-up'),
(15, 15, 6, '2025-01-16', 'scheduled', 'chest pain'),
(16, 16, 8, '2025-01-17', 'completed', 'general weakness'),
(17, 17, 1, '2025-01-18', 'scheduled', 'thyroid test'),
(18, 18, 3, '2025-01-19', 'completed', 'cold & cough'),
(19, 19, 5, '2025-01-20', 'scheduled', 'fracture checkup'),
(20, 20, 7, '2025-01-21', 'scheduled', 'diet consultation');
                     
insert into medications (med_id, med_name, category, unit_price, is_active) values
(1, 'paracetamol', 'analgesic', 2.50, true),
(2, 'amoxicillin', 'antibiotic', 5.00, true),
(3, 'ibuprofen', 'analgesic', 3.20, true),
(4, 'cetirizine', 'antihistamine', 1.80, true),
(5, 'azithromycin', 'antibiotic', 12.00, true),
(6, 'ranitidine', 'antacid', 2.00, false),
(7, 'omeprazole', 'antacid', 4.50, true),
(8, 'metformin', 'antidiabetic', 6.00, true),
(9, 'atorvastatin', 'cholesterol', 8.50, true),
(10, 'amlodipine', 'antihypertensive', 5.50, true),
(11, 'salbutamol', 'bronchodilator', 7.00, true),
(12, 'lorazepam', 'anxiolytic', 10.00, false),
(13, 'chloroquine', 'antimalarial', 3.50, false),
(14, 'doxycycline', 'antibiotic', 9.00, true),
(15, 'hydroxychloroquine', 'antimalarial', 6.50, true),
(16, 'diclofenac', 'painkiller', 4.00, true),
(17, 'losartan', 'antihypertensive', 6.20, true),
(18, 'insulin', 'antidiabetic', 20.00, true),
(19, 'multivitamin', 'supplement', 3.00, true),
(20, 'prednisone', 'steroid', 15.00, true);

insert into prescriptions (prescription_id, appointment_id, med_id, dosage, frequency, days) values
(1, 1, 1, '500mg', '2 times/day', 5),
(2, 2, 2, '250mg', '3 times/day', 7),
(3, 3, 3, '1 tablet', '1 time/day', 10),
(4, 4, 4, '10ml', '2 times/day', 5),
(5, 5, 5, '5mg', '1 time/day', 15),
(6, 6, 6, '1 capsule', '2 times/day', 7),
(7, 7, 7, '500mg', '3 times/day', 3),
(8, 8, 8, '1 drop', '2 times/day', 10),
(9, 9, 9, '650mg', '2 times/day', 5),
(10, 10, 10, '2 tablets', '2 times/day', 3),
(11, 11, 11, '500mg', '1 time/day', 7),
(12, 12, 12, '1 spray', '3 times/day', 5),
(13, 13, 13, '2ml', '2 times/day', 10),
(14, 14, 14, '20mg', '1 time/day', 14),
(15, 15, 15, '100mg', '2 times/day', 5),
(16, 16, 16, '200mg', '1 time/day', 30),
(17, 17, 17, '1 tablet', '2 times/day', 10),
(18, 18, 18, '15ml', '3 times/day', 5),
(19, 19, 19, '1 capsule', '2 times/day', 7),
(20, 20, 20, '50mg', '1 time/day', 20);


insert into labtests (test_id, test_name, category, base_price) values
(1, 'cbc', 'blood', 200.00),
(2, 'blood sugar', 'blood', 150.00),
(3, 'lipid profile', 'blood', 500.00),
(4, 'lft', 'blood', 400.00),
(5, 'kft', 'blood', 450.00),
(6, 'urine routine', 'urine', 100.00),
(7, 'uric acid', 'blood', 250.00),
(8, 'thyroid profile', 'blood', 600.00),
(9, 'vitamin d', 'blood', 800.00),
(10, 'vitamin b12', 'blood', 700.00),
(11, 'malaria test', 'blood', 300.00),
(12, 'dengue test', 'blood', 400.00),
(13, 'x-ray chest', 'imaging', 500.00),
(14, 'ecg', 'cardio', 300.00),
(15, 'echo', 'cardio', 1200.00),
(16, 'ct scan', 'imaging', 3000.00),
(17, 'mri brain', 'imaging', 5000.00),
(18, 'covid rt-pcr', 'virology', 700.00),
(19, 'hiv test', 'virology', 600.00),
(20, 'pregnancy test', 'urine', 150.00);

insert into labresults (result_id, appointment_id, test_id, result_value, result_date, status) values
(1, 1, 1, 'normal', '2025-01-05', 'normal'),
(2, 2, 2, '140 mg/dl', '2025-01-06', 'abnormal'),
(3, 3, 3, 'borderline', '2025-01-07', 'abnormal'),
(4, 4, 4, 'normal', '2025-01-08', 'normal'),
(5, 5, 5, 'elevated', '2025-01-09', 'abnormal'),
(6, 6, 6, 'clear', '2025-01-10', 'normal'),
(7, 7, 7, '7.0 mg/dl', '2025-01-11', 'abnormal'),
(8, 8, 8, 'high tsh', '2025-01-12', 'abnormal'),
(9, 9, 9, 'deficient', '2025-01-13', 'abnormal'),
(10, 10, 10, 'low', '2025-01-14', 'abnormal'),
(11, 11, 11, 'positive', '2025-01-15', 'abnormal'),
(12, 12, 12, 'negative', '2025-01-16', 'normal'),
(13, 13, 13, 'shadow', '2025-01-17', 'abnormal'),
(14, 14, 14, 'normal', '2025-01-18', 'normal'),
(15, 15, 15, 'mild leak', '2025-01-19', 'abnormal'),
(16, 16, 16, 'clear', '2025-01-20', 'normal'),
(17, 17, 17, 'lesion', '2025-01-21', 'abnormal'),
(18, 18, 18, 'negative', '2025-01-22', 'normal'),
(19, 19, 19, 'non-reactive', '2025-01-23', 'normal'),
(20, 20, 20, 'positive', '2025-01-24', 'abnormal');

insert into bills (bill_id, patient_id, bill_date, bill_type, total_amount) values
(1, 1, '2025-01-05', 'opd', 500.00),
(2, 2, '2025-01-06', 'opd', 750.00),
(3, 3, '2025-01-07', 'ipd', 15000.00),
(4, 4, '2025-01-08', 'opd', 600.00),
(5, 5, '2025-01-09', 'ipd', 22000.00),
(6, 6, '2025-01-10', 'opd', 450.00),
(7, 7, '2025-01-11', 'opd', 800.00),
(8, 8, '2025-01-12', 'ipd', 18000.00),
(9, 9, '2025-01-13', 'opd', 550.00),
(10, 10, '2025-01-14', 'ipd', 25000.00),
(11, 11, '2025-01-15', 'opd', 700.00),
(12, 12, '2025-01-16', 'ipd', 30000.00),
(13, 13, '2025-01-17', 'opd', 650.00),
(14, 14, '2025-01-18', 'ipd', 12000.00),
(15, 15, '2025-01-19', 'opd', 500.00),
(16, 16, '2025-01-20', 'opd', 950.00),
(17, 17, '2025-01-21', 'ipd', 17000.00),
(18, 18, '2025-01-22', 'opd', 400.00),
(19, 19, '2025-01-23', 'opd', 850.00),
(20, 20, '2025-01-24', 'ipd', 21000.00);

insert into payments (payment_id, bill_id, payment_date, payment_method, amount_paid) values
(1, 1, '2025-01-05', 'cash', 500.00),
(2, 2, '2025-01-06', 'upi', 750.00),
(3, 3, '2025-01-07', 'card', 10000.00),
(4, 3, '2025-01-08', 'insurance', 5000.00),
(5, 4, '2025-01-08', 'cash', 600.00),
(6, 5, '2025-01-09', 'card', 15000.00),
(7, 5, '2025-01-09', 'insurance', 7000.00),
(8, 6, '2025-01-10', 'upi', 450.00),
(9, 7, '2025-01-11', 'cash', 800.00),
(10, 8, '2025-01-12', 'insurance', 18000.00),
(11, 9, '2025-01-13', 'card', 550.00),
(12, 10, '2025-01-14', 'insurance', 25000.00),
(13, 11, '2025-01-15', 'cash', 700.00),
(14, 12, '2025-01-16', 'card', 20000.00),
(15, 12, '2025-01-16', 'insurance', 10000.00),
(16, 13, '2025-01-17', 'upi', 650.00),
(17, 14, '2025-01-18', 'cash', 12000.00),
(18, 15, '2025-01-19', 'card', 500.00),
(19, 16, '2025-01-20', 'upi', 950.00),
(20, 17, '2025-01-21', 'insurance', 17000.00);

-- 1. List patients from Pune, ordered by patient_name.
SELECT patient_id, patient_name, city
FROM Patients
WHERE city = 'Pune'
ORDER BY patient_name;

-- 2. Show appointments after '2025-01-01', newest first.
SELECT appointment_id, patient_id, doctor_id, appointment_date, status
FROM Appointments
WHERE appointment_date > '2025-01-01'
ORDER BY appointment_date DESC;

-- 3. Get distinct blood groups among patients.
SELECT DISTINCT blood_group
FROM Patients;

-- 4. Find doctors with specialization IN ('Cardiology','Orthopedics').
SELECT doctor_id, doctor_name, specialization
FROM Doctors
WHERE specialization IN ('Cardiology','Orthopedics');

-- 5. Rooms with daily_rate BETWEEN 2000 AND 8000.
SELECT room_id, room_type, daily_rate, status
FROM Rooms
WHERE daily_rate BETWEEN 2000 AND 8000;

-- 6. Medications whose name starts with “Amoxi”.
select * from medications where med_name like 'Amoxi%' ;

-- 7. Patients whose patient_name contains a space.
select * from patients where patient_name like '% %';

-- 8. Show top 10 most expensive lab tests by base_price.
SELECT test_id, test_name, category, base_price
FROM LabTests
ORDER BY base_price DESC
LIMIT 10;

-- 9. Appointments with status IN ('Completed','Cancelled') on or after 2025-07-01.
SELECT appointment_id, patient_id, doctor_id, appointment_date, status
FROM Appointments
WHERE status IN ('Completed','Cancelled')
  AND appointment_date >= '2025-07-01';

-- 10. Admissions with NULL discharge_date (currently admitted), ordered by admit_date.
SELECT admission_id, patient_id, room_id, admit_date, discharge_date
FROM Admissions
WHERE discharge_date IS NULL
ORDER BY admit_date;

--  11. Count patients per state, show only states with ≥ 50 patients.
select state , count(*)
from patients
group by state 
having count(*) >= 50;

--  12 .  For each room_type, show avg/min/max daily_rate.
select room_type , avg(daily_rate) from rooms  group by room_type;
select room_type , min(daily_rate) from rooms  group by room_type;
select room_type , max(daily_rate) from rooms  group by room_type;
select * from Rooms ;

--  13.For each status in Appointments, show count, sorted by count DESC.
select status , count(*)
from appointments 
group by status 
order by status desc  ;

--  14 Show daily appointment counts for the last 30 days.
select appointment_date , count(*)
from appointments
group by appointment_date ;

--  15 .Medications: average unit_price per category, only categories with avg > 150.
select category ,avg(unit_price) 
from medications
group by category
 having avg(unit_price) > 150;

--  16 . LabTests: total number of tests per category.
select category , count(*)
from LabTests 
group by category;

--  17 Bills: monthly total_amount for 2025 (group by month).
select total_amount ;

 --  18 Payments: success rate by method (success/total).
 select payment_method , count(*)
 from payments 
 group by payment_method;
 
--  19.Admissions: average length of stay in days for discharged cases.
 
 --  20.Patients: count per blood_group, show groups with at least 20 patients.
 select blood_group , count(*)
 from patients 
 group by blood_group;
 
--  21.List departments whose number of doctors ≥ 5.
select doctor_id , count(*)
from doctors
group by doctor_id 
having count(*) >= 5;

-- 22 Show days where > 100 appointments were scheduled.
select appointment_date , count(*)
from appointments
group by appointment_date
having count(*) > 100;

--  23.Find cities whose patients generated ≥ 5,00,000 in 2025 bills.
select city, SUM(total_amount) 
from Patients p
join Bills b on p.patient_id = b.patient_id
where year (b.bill_date) = 2025
group by city
having  SUM(total_amount) >= 500000 ;

--  24 List medications that are inactive or cost > 500.
select * from medications
where is_active = false or unit_price > 500;

-- 25.From Rooms, show Available rooms where room_type is not 'ICU', ordered by cheapest first.
select * from rooms
where room_type != 'ICU' and status = 'Available'
order by daily_rate asc ;

--  26. List appointment_id, appointment_date, patient_name, doctor_name, dept_name.
select a.appointment_id, a.appointment_date, p.patient_name, d.doctor_name, dept.dept_name
from appointments a
inner join Patients p ON a.patient_id = p.patient_id
inner join Doctors d ON a.doctor_id = d.doctor_id
inner join Departments dept ON d.dept_id = dept.dept_id; 

--  27.For each admission, show patient_name, room_type, admit_date, admitting_doctor_name.
select ad.admission_id, p.patient_name, r.room_type, ad.admit_date, d.doctor_name
from Admissions ad
inner join Patients p on ad.patient_id = p.patient_id
inner join Rooms r on ad.room_id = r.room_id
inner join Doctors d on ad.admitting_doctor_id = d.doctor_id ;

--  28 List prescribed meds: appointment_id, med_name, dosage, frequency, days, unit_price.
SELECT pr.appointment_id, m.med_name, pr.dosage, pr.frequency, pr.days, m.unit_price
FROM Prescriptions pr
inner join  Medications m on pr.med_id = m.med_id;

--  29 Show lab test results with patient_name, doctor_name, test_name, result_value, status.
select lr.result_id, p.patient_name, d.doctor_name, t.test_name, lr.result_value, lr.status
from LabResults lr
inner join Appointments a on lr.appointment_id = a.appointment_id
inner join Patients p on a.patient_id = p.patient_id
inner join  Doctors d on a.doctor_id = d.doctor_id
inner join LabTests t on lr.test_id = t.test_id;

--  30For each bill, show patient_name and total successful payments (sum), default 0 if none.

-- 31. All doctors with appointment count (0 if none)
select d.doctor_name, COUNT(a.appointment_id)
from Doctors d
left join Appointments a on d.doctor_id = a.doctor_id
group by d.doctor_name;

-- 32. All patients with admission count (0 if none)
select p.patient_name, COUNT(ad.admission_id)
from Patients p
left join Admissions ad on p.patient_id = ad.patient_id
group by p.patient_name;

-- 33. Bills with any payments (include unpaid bills)
select b.bill_id, b.total_amount, pay.payment_id, pay.amount_paid
from Bills b
left join Payments pay on b.bill_id = pay.bill_id;

 -- 34 .Rooms vs Admissions to list rooms even if never used and admissions referencing missing room.
select r.room_id , r.room_type , ad.admission_id , ad.patient_id 
from rooms r
left join admissions ad on r.room_id =  ad.room_id ;

--  35. List appointments that have no lab results.
select a.appointment_id, a.appointment_date
from Appointments a
left join LabResults lr on a.appointment_id = lr.appointment_id
where lr.result_id is null;

--  36. For each doctor, show appointments in 2025, current inpatients, and dept_name.


--  37.Sum bill totals for patients whose admitting_doctor belongs to that department.
select d.dept_id, SUM(b.total_amount)
from Bills b
inner join Patients p on b.patient_id = p.patient_id
inner join Admissions ad on p.patient_id = ad.patient_id
inner join Doctors d on d.doctor_id = ad.doctor_id
group by d.dept_id;

--  38.Compute total medicine value per patient in 2025 from prescriptions.

--  39.For each test_id, show count of times ordered and total revenue.

--  40 Find patients who had ≥ 2 admissions within 90 days 

 -- Display all patient names in uppercase form.
 select upper(patient_name)
 from patients;
 
 -- 2 Show all doctor names in lowercase form.
 select lower (doctor_name)
 from doctors;
 
-- 3 Find patients whose name length is greater than 15 characters.
select length (patient_name) > 15
from patients; 

-- 4 Show doctor names along with their character count.
select doctor_name , length(doctor_name)
from doctors;

--  5 List patients whose phone number has extra spaces at start or end.
 select patient_name  
 from patients 
 where phone != trim(phone);
 
 --  6 Extract the first 3 characters of each patient’s name.
 select left(patient_name,3)   
 from patients;

--  7 Display the last 4 digits of all patient phone numbers.
 select right(phone,4)
 from patients;

-- 8 From doctor specialization, extract the part of the string containing 'logy' if present.
 select specialization 
 from doctors 
 where specialization like '%logy';
 
 -- 9 Show patient names that start with 'A'.
select patient_name
from patients
where patient_name like 'A%' ;
 
--  10.List doctors whose name ends with 'kar'.
select doctor_name
from doctors
where doctor_name like '%kar'; 

-- 11.Find medications that contain 'cin' anywhere in the name.
select med_name
from medications
where med_name like '%cin%';

--  12. Replace the word 'Hospital' with 'Clinic' in all department names.
select  replace (dept_name ,'hospital','clinic')
from departments ;

--  13Replace spaces with hyphens in patient names.
select replace(patient_name, ' ' , '-')
from patients ;

--  14 Display patient details by combining patient_name, city, and state in one column.
 select patient_id, CONCAT(patient_name, ', ', city, ', ', state) 
from Patients;

--  15 Show a combined doctor contact string as 'Dr. - '.
select doctor_id , concat('dr', doctor_name , '-', phone)
from doctors;

--  16 List patients where the blood_group is missing and display 'Unknown' instead.


 -- 17Show gender-wise labels as 'Male Patient' or 'Female Patient'.
 select concat (gender , '- patient')
 from patients;
 
--  18Display patient names in the format: 'Last 2 letters in uppercase + remaining in lowercase'.
select patient_id,
CONCAT(
          LOWER(LEFT (patient_name,  LENGTH(patient_name))),
          UPPER(RIGHT(patient_name, 2))
       )
FROM Patients;

--  19From each department name, extract only the first word.
SELECT SUBSTRING(dept_name, 1 , 10) 
FROM Departments ; 

--  20Find the longest patient name in the database.

 select patient_name 
from patients
order by length(patient_name)desc ;

 


                      