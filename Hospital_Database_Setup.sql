CREATE DATABASE Hospital_DB;
USE Hospital_DB;

-- Data Cleaning: Renaming columns and fixing data types
ALTER TABLE admissions CHANGE `Bed ID` Bed_ID VARCHAR(50);
ALTER TABLE admissions CHANGE `Admission Date` Admission_Date DATE;
ALTER TABLE admissions CHANGE `Discharge Date` Discharge_Date DATE;
ALTER TABLE admissions CHANGE `Admission Type` Admission_Type VARCHAR(50);

ALTER TABLE billing MODIFY Treatment_Cost DECIMAL(10,2);
ALTER TABLE billing MODIFY Medicine_Cost DECIMAL(10,2);
ALTER TABLE billing MODIFY Room_Charges DECIMAL(10,2);
ALTER TABLE billing MODIFY Total_Amount DECIMAL(10,2);

ALTER TABLE patients MODIFY Age INT;
ALTER TABLE doctors MODIFY Years_Of_Experience INT;

-- Primary Keys
ALTER TABLE patients ADD PRIMARY KEY (Patient_ID);
ALTER TABLE doctors ADD PRIMARY KEY (Doctor_ID);
ALTER TABLE departments ADD PRIMARY KEY (Department_ID);
ALTER TABLE appointments ADD PRIMARY KEY (Appointment_ID);
ALTER TABLE admissions ADD PRIMARY KEY (Admission_ID);
ALTER TABLE billing ADD PRIMARY KEY (Billing_ID);

-- Foreign Keys
ALTER TABLE doctors
ADD CONSTRAINT fk_doctor_dept
FOREIGN KEY (Department_ID) REFERENCES departments(Department_ID);

ALTER TABLE appointments
ADD CONSTRAINT fk_app_patient
FOREIGN KEY (Patient_ID) REFERENCES patients(Patient_ID);

ALTER TABLE appointments
ADD CONSTRAINT fk_app_doctor
FOREIGN KEY (Doctor_ID) REFERENCES doctors(Doctor_ID);

ALTER TABLE appointments
ADD CONSTRAINT fk_app_dept
FOREIGN KEY (Department_ID) REFERENCES departments(Department_ID);

ALTER TABLE admissions
ADD CONSTRAINT fk_adm_patient
FOREIGN KEY (Patient_ID) REFERENCES patients(Patient_ID);

ALTER TABLE admissions
ADD CONSTRAINT fk_adm_doctor
FOREIGN KEY (Doctor_ID) REFERENCES doctors(Doctor_ID);

ALTER TABLE admissions
ADD CONSTRAINT fk_adm_dept
FOREIGN KEY (Department_ID) REFERENCES departments(Department_ID);

ALTER TABLE billing
ADD CONSTRAINT fk_bill_patient
FOREIGN KEY (Patient_ID) REFERENCES patients(Patient_ID);