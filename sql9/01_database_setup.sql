
-- 1. Create Database

CREATE DATABASE hospital_management;
USE hospital_management;


-- 2. Import CSV Files
-- patients.csv
-- doctors.csv
-- appointments.csv
-- treatments.csv
-- billing.csv


-- 3. Verify Imported Tables

SHOW TABLES;


-- 4. Verify Table Structures

DESCRIBE patients;
DESCRIBE doctors;
DESCRIBE appointments;
DESCRIBE treatments;
DESCRIBE billing;


-- 5. Preview Imported Data

SELECT * FROM patients LIMIT 10;
SELECT * FROM doctors LIMIT 10;
SELECT * FROM appointments LIMIT 10;
SELECT * FROM treatments LIMIT 10;
SELECT * FROM billing LIMIT 10;


-- 6. Set Data Types and Primary Keys

-- Patients

ALTER TABLE patients
MODIFY COLUMN patient_id VARCHAR(20) NOT NULL;

ALTER TABLE patients
ADD PRIMARY KEY (patient_id);


-- Doctors

ALTER TABLE doctors
MODIFY COLUMN doctor_id VARCHAR(20) NOT NULL;

ALTER TABLE doctors
ADD PRIMARY KEY (doctor_id);


-- Appointments

ALTER TABLE appointments
MODIFY COLUMN appointment_id VARCHAR(20) NOT NULL,
MODIFY COLUMN patient_id VARCHAR(20) NOT NULL,
MODIFY COLUMN doctor_id VARCHAR(20) NOT NULL;

ALTER TABLE appointments
ADD PRIMARY KEY (appointment_id);


-- Treatments

ALTER TABLE treatments
MODIFY COLUMN treatment_id VARCHAR(20) NOT NULL,
MODIFY COLUMN appointment_id VARCHAR(20) NOT NULL;

ALTER TABLE treatments
ADD PRIMARY KEY (treatment_id);


-- Billing

ALTER TABLE billing
MODIFY COLUMN bill_id VARCHAR(20) NOT NULL,
MODIFY COLUMN patient_id VARCHAR(20) NOT NULL,
MODIFY COLUMN treatment_id VARCHAR(20) NOT NULL;

ALTER TABLE billing
ADD PRIMARY KEY (bill_id);


-- 7. Add Foreign Keys

-- Appointments Foreign Keys

ALTER TABLE appointments
ADD CONSTRAINT fk_appointment_patient
FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

ADD CONSTRAINT fk_appointment_doctor
FOREIGN KEY (doctor_id)
REFERENCES doctors(doctor_id);


-- Treatments Foreign Key

ALTER TABLE treatments
ADD CONSTRAINT fk_treatment_appointment
FOREIGN KEY (appointment_id)
REFERENCES appointments(appointment_id);


-- Billing Foreign Keys

ALTER TABLE billing
ADD CONSTRAINT fk_billing_patient
FOREIGN KEY (patient_id)
REFERENCES patients(patient_id),

ADD CONSTRAINT fk_billing_treatment
FOREIGN KEY (treatment_id)
REFERENCES treatments(treatment_id);


-- 8. Verify Final Table Structures

DESCRIBE patients;
DESCRIBE doctors;
DESCRIBE appointments;
DESCRIBE treatments;
DESCRIBE billing;
