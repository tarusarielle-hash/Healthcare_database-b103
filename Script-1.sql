use healthcare_system;
-- create tables
create table patient(
    patient_id INT auto_increment primary key,
    first_name VARCHAR(50) not null,
    last_name VARCHAR(50) not null,
    email     VARCHAR(100) unique,
    insurance_provider VARCHAR(50),
    insurance_no VARCHAR(100),
    phone_no VARCHAR(50),
    Date_of_birth DATE not null,
    registration_date DATE not null
);

create table doctor(
    doctor_id INT auto_increment primary key,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_no  VARCHAR(50),
    department VARCHAR(50)
);

create table medical_record(
    record_id INT auto_increment primary key,
    blood_type VARCHAR (50),
    allegries VARCHAR (100),
    hereditary_illness VARCHAR(100),
    doctor_id INT,
    patient_id INT, 
    foreign key (patient_id) references patient(patient_id),
    foreign key (doctor_id) references doctor(doctor_id)
);

create table appointment(
    appointment_id INT auto_increment primary key,
    appointment_date DATE not null,
    appointment_time TIME not null,
    reason VARCHAR(50),
    status ENUM('Scheduled', 'Completed',
    'Cancelled', 'Missed'),
    doctor_id INT,
    patient_id INT,
    foreign key (patient_id) references patient(patient_id),
    foreign key (doctor_id) references doctor(doctor_id)
);

create table visits(
    visit_id INT auto_increment primary key,
    visit_date DATE not null,
    diagnosis VARCHAR(50),
    treatment VARCHAR(50),
    prescription VARCHAR(50),
    patient_id INT,
    doctor_id INT,
    appointment_id INT,
    foreign key (patient_id) references patient(patient_id),
    foreign key (doctor_id) references doctor(doctor_id),
    foreign key (appointment_id) references appointment(appointment_id)
);

show tables;
-- insert sample data
insert into doctor (doctor_id, first_name, last_name, phone_no, department) values 
(1, 'Melissa', 'Schnieder', '0123456789', 'General Practice'),
(2, 'Mark', 'Weber', '2134567890', 'Dermatology'),
(3, 'Andrea', 'Pullman', '3124567890', 'Orthopedics'),
(4, 'Leticia', 'Wright', '4123567890', 'Neurology'),
(5, 'Daniella', 'Trueman', '5123467890', 'Gynecology');

insert into patient (patient_id, first_name, last_name, email, insurance_provider, insurance_no, phone_no, Date_of_birth, registration_date) values 
(1, 'Lena', 'Hoffman', 'lena.hoffman@gmail.com', 'TK', 'A123456789', '0221345678', '2001-04-13', '2024-11-02'),
(2, 'Timothy', 'Chalamet', 'timothy.chalamet@gmail.com', 'AOK', 'B213446789', '0231455789','2000-06-11', '2024-05-22'),
(3, 'Laurence', 'Feige', 'laurence.feige@gmail.com', 'BARMER', 'C3221567890', '02432165789', '1999-07-12', '2024-08-11'),
(4, 'Mia', 'Schulz', 'mia.schulz@gmail.com', 'TK', 'A1134567890', '0233987654', '2005-03-23', '2023-07-09'),
(5, 'Sofia', 'Meyer', 'sofia.meyer@gmail.com', 'AOK', 'D3324567890', '0244556789', '2005-07-23', '2024-02-04');

insert into medical_record (record_id, patient_id, doctor_id, blood_type, allegries, hereditary_illness) values 
(1, 1, 1, 'A+', 'Pollen', 'None'),
(2, 2, 4, 'O+', 'Penicillin', 'Diabetes type 2'),
(3, 3, 2, 'B+', 'None', 'Hypertension'),
(4, 4, 5, 'AB-', 'Peanuts', 'None'),
(5, 5, 3, 'O-', 'None', 'Migraine');

insert into appointment (appointment_id, appointment_date, appointment_time, patient_id, doctor_id, reason, status) values 
(1, '2026-11-03', '13:00', 1, 1, 'Annual Check-Up', 'Completed'),
(2, '2026-11-06', '12:00', 2, 4, 'Recurring headaches', 'Completed'),
(3, '2026-11-10', '10:00', 3, 2, 'Skin rash', 'Completed'),
(4, '2026-11-12', '11:00', 4, 5, 'Follow-Up', 'Cancelled'),
(5, '2026-12-18', '15:00', 5, 3, 'Knee Pain', 'Scheduled'),
(6, '2026-11-20', '16:00', 1, 1, 'Flu symptoms', 'Completed');

insert into visits (visit_id, patient_id, appointment_id, visit_date, doctor_id, diagnosis, treatment, prescription) values 
(1, 1, 1, '2026-11-03', 1, 'Healthy', 'Routine examination', null),
(2, 2, 2, '2026-11-06', 4, 'Migraine', 'Clinical Assessment', 'Paracetamol 500mg'),
(3, 3, 3, '2026-11-10', 2, 'Contact Dermatitis', 'Topical cream', 'Hydrocortisone cream'),
(4, 1, 6, '2026-11-20', 1, 'Common cold', 'Rest', 'Paracetamol 500mg');

-- queries
select *
from doctor;

select *
from patient;

select *
from medical_record;

select *
from appointment;

select *
from visits;
-- read and filter: find the patients born after 2000 
select *
from patient
where Date_of_birth > '2000-12-31'
order by Date_of_birth;
-- create: register a new patient
insert into patient (patient_id, first_name, last_name, email, insurance_provider, insurance_no, phone_no, Date_of_birth, registration_date) values 
(7, 'Maria', 'Bulock', 'maria.bulock@gmail.com', 'AOK', 'B223345689', '0234556699', '2006-11-11', '2025-12-11')
-- create a new appointment

insert into appointment (appointment_id, appointment_date, appointment_time, patient_id, doctor_id, reason, status) values 
(7, '2027-11-11', '14:00', 7, 1, 'Stomachache', 'Scheduled')
-- update insurance provider

update patient
set insurance_provider = 'BARMER'
where patient_id = 1;
-- delete an appointment
delete from appointment 
where appointment_id = 7;
-- joins: lists each patient with their appointment details
select p.patient_id, p.first_name, p.last_name, a.appointment_id, a.status
from patient p
left join appointment a
on p.patient_id = a.patient_id;
-- joins that find gaps: finds patients without appointments
select p.patient_id, p.first_name, p.last_name
from patient p
left join appointment a
on p.patient_id = a.patient_id 
where a.appointment_id is null;
-- aggregation count the number of patients treated by each doctor
select d.doctor_id, d.first_name, d.last_name, COUNT(distinct v.patient_id) as total_patients
from doctor d 
left join visits v
on d.doctor_id = v.doctor_id 
group by d.doctor_id, d.first_name, d.last_name;
-- filtering groups: find doctors who have treated more than 5 patients
select d.doctor_id, d.first_name, d.last_name, COUNT(distinct v.patient_id) as total_patients
from doctor d
left join visits v
on d.doctor_id = v.doctor_id 
group by d.doctor_id, d.first_name, d.last_name 
having COUNT(distinct v.patient_id) > 5;
-- subquery: find patients who have more visits than the average person
select patient_id, COUNT(*) as total
from visits v 
group by patient_id;

select AVG(total)
from (
   select patient_id, COUNT(*) as total
   from visits v
   group by patient_id 
 ) as t;

select patient_id, COUNT(*) 
from visits v
group by patient_id 
having COUNT(*) > (
      select AVG(total)
      from (
          select patient_id, COUNT(*) as total
          from visits v
          group by patient_id
      ) as t
);
-- view creates a summary of patients and their appointment details
create view patient_record_summary as
select p.first_name, a.appointment_date, a.reason, a.status
from patient p
inner join appointment a on p.patient_id = a.patient_id;

select * from patient_record_summary;
select * from patient_record_summary where status = 'Scheduled';
-- indexing create an index on patient id and compares query performance with explain
create index idx_patient_id on patient(patient_id);

explain select * from visits where diagnosis = 'Contact dermatitis';
create index idx_diagnosis on visits (diagnosis);




