-- Q6. Hotel Booking System (SQL Server / T-SQL)
CREATE DATABASE sainim_q6;
GO
USE sainim_q6;
GO

CREATE TABLE sainim_Branch (
    branch_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    branch_name NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_RoomType (
    type_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    type_name NVARCHAR(100) NOT NULL UNIQUE,
    capacity INT NOT NULL,
    price_per_night DECIMAL(12,2) NOT NULL,
    CHECK (price_per_night > 0)
);
GO

CREATE TABLE sainim_Guest (
    guest_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    guest_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Service (
    service_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    service_name NVARCHAR(100) NOT NULL UNIQUE,
    charge DECIMAL(12,2) NOT NULL,
    CHECK (charge >= 0)
);
GO

CREATE TABLE sainim_Room (
    room_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    room_no NVARCHAR(100) NOT NULL,
    status NVARCHAR(100) NOT NULL,
    branch_id INT NOT NULL,
    type_id INT NOT NULL,
    CONSTRAINT FK_Room_branch_id FOREIGN KEY (branch_id) REFERENCES sainim_Branch(branch_id),
    CONSTRAINT FK_Room_type_id FOREIGN KEY (type_id) REFERENCES sainim_RoomType(type_id),
    UNIQUE (branch_id, room_no)
);
GO

CREATE TABLE sainim_Reservation (
    reservation_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    status NVARCHAR(100) NOT NULL,
    guest_id INT NOT NULL,
    CONSTRAINT FK_Reservation_guest_id FOREIGN KEY (guest_id) REFERENCES sainim_Guest(guest_id),
    CHECK (check_out > check_in)
);
GO

CREATE TABLE sainim_Employee (
    employee_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    employee_name NVARCHAR(100) NOT NULL,
    job_title NVARCHAR(100) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT FK_Employee_branch_id FOREIGN KEY (branch_id) REFERENCES sainim_Branch(branch_id)
);
GO

CREATE TABLE sainim_ServiceUsage (
    usage_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    used_on DATETIME2 NOT NULL,
    quantity INT NOT NULL,
    reservation_id INT NOT NULL,
    service_id INT NOT NULL,
    CONSTRAINT FK_ServiceUsage_reservation_id FOREIGN KEY (reservation_id) REFERENCES sainim_Reservation(reservation_id),
    CONSTRAINT FK_ServiceUsage_service_id FOREIGN KEY (service_id) REFERENCES sainim_Service(service_id),
    CHECK (quantity > 0)
);
GO

CREATE TABLE sainim_Invoice (
    invoice_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    issue_date DATE NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    reservation_id INT NOT NULL,
    CONSTRAINT FK_Invoice_reservation_id FOREIGN KEY (reservation_id) REFERENCES sainim_Reservation(reservation_id),
    UNIQUE (reservation_id)
);
GO

CREATE TABLE sainim_ReservationRoom (
    reservation_id INT NOT NULL,
    room_id INT NOT NULL,
    CONSTRAINT FK_ReservationRoom_reservation_id FOREIGN KEY (reservation_id) REFERENCES sainim_Reservation(reservation_id),
    CONSTRAINT FK_ReservationRoom_room_id FOREIGN KEY (room_id) REFERENCES sainim_Room(room_id),
    PRIMARY KEY (reservation_id, room_id)
);
GO

CREATE TABLE sainim_Payment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    method NVARCHAR(100) NOT NULL,
    paid_at DATETIME2 NOT NULL,
    invoice_id INT NOT NULL,
    CONSTRAINT FK_Payment_invoice_id FOREIGN KEY (invoice_id) REFERENCES sainim_Invoice(invoice_id),
    CHECK (amount > 0)
);
GO
