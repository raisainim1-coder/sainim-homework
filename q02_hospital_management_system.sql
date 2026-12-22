-- Q2. Hospital Management System (SQL Server / T-SQL)
CREATE DATABASE sainim_q2;
GO
USE sainim_q2;
GO

CREATE TABLE sainim_Department (
    dept_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    dept_name NVARCHAR(100) NOT NULL UNIQUE,
    location NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Specialization (
    spec_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    spec_name NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Patient (
    patient_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    patient_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Room (
    room_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    room_no NVARCHAR(100) NOT NULL UNIQUE,
    room_type NVARCHAR(100) NOT NULL,
    daily_charge DECIMAL(12,2) NOT NULL
);
GO

CREATE TABLE sainim_Medicine (
    medicine_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    medicine_name NVARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL
);
GO

CREATE TABLE sainim_Doctor (
    doctor_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    doctor_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    CONSTRAINT FK_Doctor_dept_id FOREIGN KEY (dept_id) REFERENCES sainim_Department(dept_id)
);
GO

CREATE TABLE sainim_Nurse (
    nurse_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nurse_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    shift NVARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    CONSTRAINT FK_Nurse_dept_id FOREIGN KEY (dept_id) REFERENCES sainim_Department(dept_id)
);
GO

CREATE TABLE sainim_Admission (
    admission_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    admit_date DATE NOT NULL,
    discharge_date DATE NULL,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    CONSTRAINT FK_Admission_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id),
    CONSTRAINT FK_Admission_room_id FOREIGN KEY (room_id) REFERENCES sainim_Room(room_id),
    CHECK (discharge_date IS NULL OR discharge_date >= admit_date)
);
GO

CREATE TABLE sainim_LabTest (
    test_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    test_name NVARCHAR(100) NOT NULL,
    result NVARCHAR(100) NULL,
    test_date DATE NOT NULL,
    patient_id INT NOT NULL,
    CONSTRAINT FK_LabTest_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id)
);
GO

CREATE TABLE sainim_Bill (
    bill_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    bill_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    status NVARCHAR(100) NOT NULL,
    patient_id INT NOT NULL,
    CONSTRAINT FK_Bill_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id),
    CHECK (amount >= 0)
);
GO

CREATE TABLE sainim_Appointment (
    appt_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    appt_time DATETIME2 NOT NULL,
    status NVARCHAR(100) NOT NULL,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    CONSTRAINT FK_Appointment_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id),
    CONSTRAINT FK_Appointment_doctor_id FOREIGN KEY (doctor_id) REFERENCES sainim_Doctor(doctor_id)
);
GO

CREATE TABLE sainim_Prescription (
    presc_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    presc_date DATE NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    CONSTRAINT FK_Prescription_doctor_id FOREIGN KEY (doctor_id) REFERENCES sainim_Doctor(doctor_id),
    CONSTRAINT FK_Prescription_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id)
);
GO

CREATE TABLE sainim_DoctorSpecialization (
    doctor_id INT NOT NULL,
    spec_id INT NOT NULL,
    CONSTRAINT FK_DoctorSpecialization_doctor_id FOREIGN KEY (doctor_id) REFERENCES sainim_Doctor(doctor_id),
    CONSTRAINT FK_DoctorSpecialization_spec_id FOREIGN KEY (spec_id) REFERENCES sainim_Specialization(spec_id),
    PRIMARY KEY (doctor_id, spec_id)
);
GO

CREATE TABLE sainim_Treatment (
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    CONSTRAINT FK_Treatment_doctor_id FOREIGN KEY (doctor_id) REFERENCES sainim_Doctor(doctor_id),
    CONSTRAINT FK_Treatment_patient_id FOREIGN KEY (patient_id) REFERENCES sainim_Patient(patient_id),
    PRIMARY KEY (doctor_id, patient_id)
);
GO

CREATE TABLE sainim_PrescriptionItem (
    item_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    dosage NVARCHAR(100) NOT NULL,
    days INT NOT NULL,
    presc_id INT NOT NULL,
    medicine_id INT NOT NULL,
    CONSTRAINT FK_PrescriptionItem_presc_id FOREIGN KEY (presc_id) REFERENCES sainim_Prescription(presc_id),
    CONSTRAINT FK_PrescriptionItem_medicine_id FOREIGN KEY (medicine_id) REFERENCES sainim_Medicine(medicine_id),
    CHECK (days > 0)
);
GO
