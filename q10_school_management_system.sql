-- Q10. School Management System (SQL Server / T-SQL)
CREATE DATABASE sainim_q10;
GO
USE sainim_q10;
GO

CREATE TABLE sainim_Guardian (
    guardian_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    guardian_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Teacher (
    teacher_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    teacher_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Subject (
    subject_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    subject_name NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Driver (
    driver_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    driver_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    license_ref NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Class (
    class_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    class_name NVARCHAR(100) NOT NULL UNIQUE,
    class_teacher_id INT NOT NULL,
    CONSTRAINT FK_Class_class_teacher_id FOREIGN KEY (class_teacher_id) REFERENCES sainim_Teacher(teacher_id),
    UNIQUE (class_teacher_id)
);
GO

CREATE TABLE sainim_BusRoute (
    route_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    route_name NVARCHAR(100) NOT NULL UNIQUE,
    bus_no NVARCHAR(100) NOT NULL,
    driver_id INT NOT NULL,
    CONSTRAINT FK_BusRoute_driver_id FOREIGN KEY (driver_id) REFERENCES sainim_Driver(driver_id)
);
GO

CREATE TABLE sainim_Section (
    section_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    section_name NVARCHAR(100) NOT NULL,
    class_id INT NOT NULL,
    CONSTRAINT FK_Section_class_id FOREIGN KEY (class_id) REFERENCES sainim_Class(class_id),
    UNIQUE (class_id, section_name)
);
GO

CREATE TABLE sainim_Teaching (
    teaching_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    academic_year INT NOT NULL,
    teacher_id INT NOT NULL,
    subject_id INT NOT NULL,
    class_id INT NOT NULL,
    CONSTRAINT FK_Teaching_teacher_id FOREIGN KEY (teacher_id) REFERENCES sainim_Teacher(teacher_id),
    CONSTRAINT FK_Teaching_subject_id FOREIGN KEY (subject_id) REFERENCES sainim_Subject(subject_id),
    CONSTRAINT FK_Teaching_class_id FOREIGN KEY (class_id) REFERENCES sainim_Class(class_id),
    UNIQUE (teacher_id, subject_id, class_id, academic_year)
);
GO

CREATE TABLE sainim_Student (
    student_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    student_name NVARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    address NVARCHAR(100) NOT NULL,
    section_id INT NOT NULL,
    route_id INT NULL,
    CONSTRAINT FK_Student_section_id FOREIGN KEY (section_id) REFERENCES sainim_Section(section_id),
    CONSTRAINT FK_Student_route_id FOREIGN KEY (route_id) REFERENCES sainim_BusRoute(route_id)
);
GO

CREATE TABLE sainim_Attendance (
    attendance_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    att_date DATE NOT NULL,
    status NVARCHAR(100) NOT NULL,
    student_id INT NOT NULL,
    CONSTRAINT FK_Attendance_student_id FOREIGN KEY (student_id) REFERENCES sainim_Student(student_id),
    UNIQUE (student_id, att_date)
);
GO

CREATE TABLE sainim_ExamResult (
    result_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    exam_name NVARCHAR(100) NOT NULL,
    marks DECIMAL(12,2) NOT NULL,
    student_id INT NOT NULL,
    subject_id INT NOT NULL,
    CONSTRAINT FK_ExamResult_student_id FOREIGN KEY (student_id) REFERENCES sainim_Student(student_id),
    CONSTRAINT FK_ExamResult_subject_id FOREIGN KEY (subject_id) REFERENCES sainim_Subject(subject_id),
    CHECK (marks >= 0)
);
GO

CREATE TABLE sainim_FeePayment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    paid_on DATE NOT NULL,
    student_id INT NOT NULL,
    CONSTRAINT FK_FeePayment_student_id FOREIGN KEY (student_id) REFERENCES sainim_Student(student_id),
    CHECK (amount > 0)
);
GO

CREATE TABLE sainim_StudentGuardian (
    guardian_id INT NOT NULL,
    student_id INT NOT NULL,
    CONSTRAINT FK_StudentGuardian_guardian_id FOREIGN KEY (guardian_id) REFERENCES sainim_Guardian(guardian_id),
    CONSTRAINT FK_StudentGuardian_student_id FOREIGN KEY (student_id) REFERENCES sainim_Student(student_id),
    PRIMARY KEY (guardian_id, student_id)
);
GO
