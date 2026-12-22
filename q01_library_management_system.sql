-- Q1. Library Management System (SQL Server / T-SQL)
CREATE DATABASE sainim_q1;
GO
USE sainim_q1;
GO

CREATE TABLE sainim_Book (
    isbn NVARCHAR(20) NOT NULL PRIMARY KEY,
    title NVARCHAR(100) NOT NULL,
    publisher NVARCHAR(100) NOT NULL,
    edition NVARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    CHECK (price >= 0)
);
GO

CREATE TABLE sainim_Author (
    author_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    author_name NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Member (
    member_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    member_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Staff (
    staff_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    staff_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Loan (
    loan_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    isbn NVARCHAR(20) NOT NULL,
    member_id INT NOT NULL,
    issued_by INT NOT NULL,
    received_by INT NULL,
    CONSTRAINT FK_Loan_isbn FOREIGN KEY (isbn) REFERENCES sainim_Book(isbn),
    CONSTRAINT FK_Loan_member_id FOREIGN KEY (member_id) REFERENCES sainim_Member(member_id),
    CONSTRAINT FK_Loan_issued_by FOREIGN KEY (issued_by) REFERENCES sainim_Staff(staff_id),
    CONSTRAINT FK_Loan_received_by FOREIGN KEY (received_by) REFERENCES sainim_Staff(staff_id),
    CHECK (due_date >= issue_date)
);
GO

CREATE TABLE sainim_Reservation (
    reservation_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    res_date DATE NOT NULL,
    res_status NVARCHAR(100) NOT NULL,
    member_id INT NOT NULL,
    isbn NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Reservation_member_id FOREIGN KEY (member_id) REFERENCES sainim_Member(member_id),
    CONSTRAINT FK_Reservation_isbn FOREIGN KEY (isbn) REFERENCES sainim_Book(isbn)
);
GO

CREATE TABLE sainim_BookAuthor (
    author_id INT NOT NULL,
    isbn NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_BookAuthor_author_id FOREIGN KEY (author_id) REFERENCES sainim_Author(author_id),
    CONSTRAINT FK_BookAuthor_isbn FOREIGN KEY (isbn) REFERENCES sainim_Book(isbn),
    PRIMARY KEY (author_id, isbn)
);
GO

CREATE TABLE sainim_Fine (
    fine_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    fine_amount DECIMAL(12,2) NOT NULL,
    fine_status NVARCHAR(100) NOT NULL,
    loan_id INT NOT NULL,
    CONSTRAINT FK_Fine_loan_id FOREIGN KEY (loan_id) REFERENCES sainim_Loan(loan_id),
    CHECK (fine_amount >= 0),
    UNIQUE (loan_id)
);
GO
