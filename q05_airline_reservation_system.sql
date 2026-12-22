-- Q5. Airline Reservation System (SQL Server / T-SQL)
CREATE DATABASE sainim_q5;
GO
USE sainim_q5;
GO

CREATE TABLE sainim_Airport (
    airport_code NVARCHAR(20) NOT NULL PRIMARY KEY,
    airport_name NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL,
    country NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Aircraft (
    aircraft_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    model NVARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    CHECK (capacity > 0)
);
GO

CREATE TABLE sainim_Passenger (
    passenger_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    passenger_name NVARCHAR(100) NOT NULL,
    passport_no NVARCHAR(100) NOT NULL UNIQUE,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Crew (
    crew_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    crew_name NVARCHAR(100) NOT NULL,
    crew_role NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Route (
    route_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    distance_km INT NOT NULL,
    origin_code NVARCHAR(20) NOT NULL,
    destination_code NVARCHAR(20) NOT NULL,
    CONSTRAINT FK_Route_origin_code FOREIGN KEY (origin_code) REFERENCES sainim_Airport(airport_code),
    CONSTRAINT FK_Route_destination_code FOREIGN KEY (destination_code) REFERENCES sainim_Airport(airport_code),
    CHECK (distance_km > 0),
    CHECK (origin_code <> destination_code)
);
GO

CREATE TABLE sainim_Flight (
    flight_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    flight_no NVARCHAR(100) NOT NULL,
    departure_time DATETIME2 NOT NULL,
    arrival_time DATETIME2 NOT NULL,
    route_id INT NOT NULL,
    aircraft_id INT NOT NULL,
    CONSTRAINT FK_Flight_route_id FOREIGN KEY (route_id) REFERENCES sainim_Route(route_id),
    CONSTRAINT FK_Flight_aircraft_id FOREIGN KEY (aircraft_id) REFERENCES sainim_Aircraft(aircraft_id),
    CHECK (arrival_time > departure_time),
    UNIQUE (flight_no, departure_time)
);
GO

CREATE TABLE sainim_Ticket (
    ticket_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    seat_no NVARCHAR(100) NOT NULL,
    travel_class NVARCHAR(100) NOT NULL,
    fare DECIMAL(12,2) NOT NULL,
    booked_at DATETIME2 NOT NULL,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    CONSTRAINT FK_Ticket_passenger_id FOREIGN KEY (passenger_id) REFERENCES sainim_Passenger(passenger_id),
    CONSTRAINT FK_Ticket_flight_id FOREIGN KEY (flight_id) REFERENCES sainim_Flight(flight_id),
    UNIQUE (flight_id, seat_no),
    CHECK (fare > 0)
);
GO

CREATE TABLE sainim_FlightCrew (
    flight_id INT NOT NULL,
    crew_id INT NOT NULL,
    CONSTRAINT FK_FlightCrew_flight_id FOREIGN KEY (flight_id) REFERENCES sainim_Flight(flight_id),
    CONSTRAINT FK_FlightCrew_crew_id FOREIGN KEY (crew_id) REFERENCES sainim_Crew(crew_id),
    PRIMARY KEY (flight_id, crew_id)
);
GO

CREATE TABLE sainim_Baggage (
    baggage_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    weight_kg DECIMAL(12,2) NOT NULL,
    tag_no NVARCHAR(100) NOT NULL UNIQUE,
    ticket_id INT NOT NULL,
    CONSTRAINT FK_Baggage_ticket_id FOREIGN KEY (ticket_id) REFERENCES sainim_Ticket(ticket_id),
    CHECK (weight_kg > 0)
);
GO

CREATE TABLE sainim_Payment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    method NVARCHAR(100) NOT NULL,
    paid_at DATETIME2 NOT NULL,
    ticket_id INT NOT NULL,
    CONSTRAINT FK_Payment_ticket_id FOREIGN KEY (ticket_id) REFERENCES sainim_Ticket(ticket_id),
    CHECK (amount > 0)
);
GO
