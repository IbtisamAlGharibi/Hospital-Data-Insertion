use Hospital;


INSERT INTO Patient 
(patientId, Fname, Lname, email, gender, blood, DOB, phone) 
VALUES
(3001, 'Ahmed', 'Salim', 'ahmed@gmail.com', 'Male', 'O+', '1995-04-12', 91234567),
(3002, 'Mona', 'Hassan', 'mona@gmail.com', 'Female', 'A+', '1998-07-25', 92345678),
(3003, 'Khalid', 'Ali', 'khalid@gmail.com', 'Male', 'B+', '1992-11-03', 93456789),
(3004, 'Sara', 'Nasser', 'sara@gmail.com', 'Female', 'AB+', '2000-01-15', 94567890),
(3005, 'Yousef', 'Mahmood', 'yousef@gmail.com', 'Male', 'O-', '1989-09-28', 95678901),
(3006, 'Huda', 'Saeed', 'huda@gmail.com', 'Female', 'A-', '1997-06-19', 96789012),
(3007, 'Omar', 'Jabir', 'omar@gmail.com', 'Male', 'B-', '1993-12-07', 97890123);

use Hospital;

INSERT INTO Doctor
(doctorId, Name, email, phone, licence, specialization, qualification)
VALUES
(4001, 'Dr Ahmed', 'ahmed@hospital.com', 91230001, 'LIC1001', 'Cardiology', 'MBBS'),
(4002, 'Dr Sara', 'sara@hospital.com', 91230002, 'LIC1002', 'Neurology', 'MD'),
(4003, 'Dr Khalid', 'khalid@hospital.com', 91230003, 'LIC1003', 'Orthopedics', 'MBBS'),
(4004, 'Dr Mona', 'mona@hospital.com', 91230004, 'LIC1004', 'Pediatrics', 'PhD'),
(4005, 'Dr Omar', 'omar@hospital.com', 91230005, 'LIC1005', 'Dermatology', 'MD'),
(4006, 'Dr Huda', 'huda@hospital.com', 91230006, 'LIC1006', 'Radiology', 'MBBS');

INSERT INTO Appointment
(id, appointmentTime, appointmentDate, patientID, doctorID, reason, appointmentType, appointmentStatus)
VALUES
(5001, 900, '2026-05-20', 3001, 4001, 'Heart Checkup', 'Consultation', 'Completed'),
(5002, 1030, '2026-05-21', 3002, 4002, 'Headache Problem', 'Follow-up', 'Scheduled'),
(5003, 1100, '2026-05-22', 3003, 4003, 'Knee Pain', 'Consultation', 'Pending'),
(5004, 1400, '2026-05-23', 3004, 4004, 'Child Fever', 'Emergency', 'Completed'),
(5005, 1530, '2026-05-24', 3005, 4005, 'Skin Allergy', 'Consultation', 'Scheduled'),
(5006, 1000, '2026-05-25', 3006, 4006, 'X-Ray Review', 'Follow-up', 'Pending'),
(5007, 1300, '2026-05-26', 3007, 4001, 'Chest Pain', 'Emergency', 'Scheduled');

select * from Patient;
select * from Doctor;
select * from Appointment;

create table Patients(
PatientID int ,
Name varchar(20),
Age int,
Gender varchar(10)
);

INSERT INTO Patients
(PatientID, Name, Age, Gender)
VALUES
(7001, 'Ahmed Salim', 28, 'Male'),
(7002, 'Mona Hassan', 24, 'Female'),
(7003, 'Khalid Ali', 31, 'Male'),
(7004, 'Sara Nasser', 22, 'Female'),
(7005, 'Yousef Mahmood', 35, 'Male'),
(7006, 'Huda Saeed', 27, 'Female'),
(7007, 'Omar Jabir', 30, 'Male');

select * from Patients;

update Patients
set Age = 30
where PatientID = 7001;

update Doctor 
set specialization = 'Cardiology'
where doctorId = 4002;

select * from Doctor;


update Patients
set Name = 'Huda Said'
where PatientID = 7006;

select * from Appointment;

update Appointment
set doctorID = 4002
where patientID = 3001;

select * from Patient;

delete from Patient 
where patientId = 3007;

delete from Appointment
where doctorID =4002;

select * from Appointment;

drop table MedicalNotes;
