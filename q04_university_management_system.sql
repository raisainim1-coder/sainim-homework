-- Q4. University Management System (SQL Server / T-SQL)
CREATE DATABASE sainim_q4;
GO
USE sainim_q4;
GO

CREATE TABLE sainim_Faculty (
    faculty_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    faculty_name NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Course (
    course_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    course_code NVARCHAR(100) NOT NULL UNIQUE,
    title NVARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    CHECK (credits > 0)
);
GO

CREATE TABLE sainim_Classroom (
    room_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    room_no NVARCHAR(100) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    CHECK (capacity > 0)
);
GO

CREATE TABLE sainim_Timetable (
    slot_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    day_name NVARCHAR(100) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    course_id INT NOT NULL,
    room_id INT NOT NULL,
    CONSTRAINT FK_Timetable_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    CONSTRAINT FK_Timetable_room_id FOREIGN KEY (room_id) REFERENCES sainim_Classroom(room_id),
    CHECK (end_time > start_time),
    UNIQUE (room_id, day_name, start_time)
);
GO

CREATE TABLE sainim_Examination (
    exam_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    exam_date DATE NOT NULL,
    exam_type NVARCHAR(100) NOT NULL,
    full_marks INT NOT NULL,
    course_id INT NOT NULL,
    room_id INT NOT NULL,
    CONSTRAINT FK_Examination_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    CONSTRAINT FK_Examination_room_id FOREIGN KEY (room_id) REFERENCES sainim_Classroom(room_id)
);
GO

CREATE TABLE sainim_Prerequisite (
    course_id INT NOT NULL,
    prerequisite_id INT NOT NULL,
    CONSTRAINT FK_Prerequisite_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    CONSTRAINT FK_Prerequisite_prerequisite_id FOREIGN KEY (prerequisite_id) REFERENCES sainim_Course(course_id),
    PRIMARY KEY (course_id, prerequisite_id),
    CHECK (course_id <> prerequisite_id)
);
GO

CREATE TABLE sainim_Department (
    dept_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    dept_name NVARCHAR(100) NOT NULL UNIQUE,
    faculty_id INT NOT NULL,
    head_teacher_id INT NULL,
    CONSTRAINT FK_Department_faculty_id FOREIGN KEY (faculty_id) REFERENCES sainim_Faculty(faculty_id)
);
GO

CREATE TABLE sainim_Program (
    program_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    program_name NVARCHAR(100) NOT NULL,
    duration_years INT NOT NULL,
    dept_id INT NOT NULL,
    CONSTRAINT FK_Program_dept_id FOREIGN KEY (dept_id) REFERENCES sainim_Department(dept_id)
);
GO

CREATE TABLE sainim_Teacher (
    teacher_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    teacher_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    dept_id INT NOT NULL,
    CONSTRAINT FK_Teacher_dept_id FOREIGN KEY (dept_id) REFERENCES sainim_Department(dept_id)
);
GO

CREATE TABLE sainim_Student (
    student_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    student_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE,
    program_id INT NOT NULL,
    CONSTRAINT FK_Student_program_id FOREIGN KEY (program_id) REFERENCES sainim_Program(program_id)
);
GO

CREATE TABLE sainim_ProgramCourse (
    program_id INT NOT NULL,
    course_id INT NOT NULL,
    CONSTRAINT FK_ProgramCourse_program_id FOREIGN KEY (program_id) REFERENCES sainim_Program(program_id),
    CONSTRAINT FK_ProgramCourse_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    PRIMARY KEY (program_id, course_id)
);
GO

CREATE TABLE sainim_TeacherCourse (
    teacher_id INT NOT NULL,
    course_id INT NOT NULL,
    CONSTRAINT FK_TeacherCourse_teacher_id FOREIGN KEY (teacher_id) REFERENCES sainim_Teacher(teacher_id),
    CONSTRAINT FK_TeacherCourse_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    PRIMARY KEY (teacher_id, course_id)
);
GO

CREATE TABLE sainim_Enrollment (
    enrollment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    semester NVARCHAR(100) NOT NULL,
    year INT NOT NULL,
    grade NVARCHAR(100) NULL,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    CONSTRAINT FK_Enrollment_student_id FOREIGN KEY (student_id) REFERENCES sainim_Student(student_id),
    CONSTRAINT FK_Enrollment_course_id FOREIGN KEY (course_id) REFERENCES sainim_Course(course_id),
    UNIQUE (student_id, course_id, semester, [year])
);
GO

ALTER TABLE sainim_Department ADD CONSTRAINT FK_Department_head_teacher_id FOREIGN KEY (head_teacher_id) REFERENCES sainim_Teacher(teacher_id);
GO

CREATE UNIQUE INDEX UX_Department_head_teacher_id ON sainim_Department(head_teacher_id) WHERE head_teacher_id IS NOT NULL;
GO
