-- Q9. Movie Ticket Booking System (SQL Server / T-SQL)
CREATE DATABASE sainim_q9;
GO
USE sainim_q9;
GO

CREATE TABLE sainim_Theatre (
    theatre_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    theatre_name NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Movie (
    movie_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    title NVARCHAR(100) NOT NULL,
    genre NVARCHAR(100) NOT NULL,
    language_name NVARCHAR(100) NOT NULL,
    duration_min INT NOT NULL,
    CHECK (duration_min > 0)
);
GO

CREATE TABLE sainim_CastMember (
    cast_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    cast_name NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Customer (
    customer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Offer (
    offer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    offer_name NVARCHAR(100) NOT NULL,
    discount_percent DECIMAL(12,2) NOT NULL
);
GO

CREATE TABLE sainim_FoodCombo (
    combo_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    combo_name NVARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL
);
GO

CREATE TABLE sainim_Screen (
    screen_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    screen_name NVARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    theatre_id INT NOT NULL,
    CONSTRAINT FK_Screen_theatre_id FOREIGN KEY (theatre_id) REFERENCES sainim_Theatre(theatre_id)
);
GO

CREATE TABLE sainim_Booking (
    booking_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    booked_at DATETIME2 NOT NULL,
    channel NVARCHAR(100) NOT NULL,
    customer_id INT NULL,
    offer_id INT NULL,
    CONSTRAINT FK_Booking_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_Booking_offer_id FOREIGN KEY (offer_id) REFERENCES sainim_Offer(offer_id),
    CHECK (channel IN ('ONLINE','COUNTER'))
);
GO

CREATE TABLE sainim_MovieCast (
    cast_id INT NOT NULL,
    movie_id INT NOT NULL,
    CONSTRAINT FK_MovieCast_cast_id FOREIGN KEY (cast_id) REFERENCES sainim_CastMember(cast_id),
    CONSTRAINT FK_MovieCast_movie_id FOREIGN KEY (movie_id) REFERENCES sainim_Movie(movie_id),
    PRIMARY KEY (cast_id, movie_id)
);
GO

CREATE TABLE sainim_Seat (
    seat_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    seat_row NVARCHAR(100) NOT NULL,
    seat_number INT NOT NULL,
    seat_type NVARCHAR(100) NOT NULL,
    screen_id INT NOT NULL,
    CONSTRAINT FK_Seat_screen_id FOREIGN KEY (screen_id) REFERENCES sainim_Screen(screen_id),
    UNIQUE (screen_id, seat_row, seat_number)
);
GO

CREATE TABLE sainim_Show (
    show_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    start_time DATETIME2 NOT NULL,
    ticket_price DECIMAL(12,2) NOT NULL,
    screen_id INT NOT NULL,
    movie_id INT NOT NULL,
    CONSTRAINT FK_Show_screen_id FOREIGN KEY (screen_id) REFERENCES sainim_Screen(screen_id),
    CONSTRAINT FK_Show_movie_id FOREIGN KEY (movie_id) REFERENCES sainim_Movie(movie_id),
    CHECK (ticket_price > 0),
    UNIQUE (screen_id, start_time)
);
GO

CREATE TABLE sainim_ComboPurchase (
    purchase_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    quantity INT NOT NULL,
    booking_id INT NOT NULL,
    combo_id INT NOT NULL,
    CONSTRAINT FK_ComboPurchase_booking_id FOREIGN KEY (booking_id) REFERENCES sainim_Booking(booking_id),
    CONSTRAINT FK_ComboPurchase_combo_id FOREIGN KEY (combo_id) REFERENCES sainim_FoodCombo(combo_id),
    CHECK (quantity > 0)
);
GO

CREATE TABLE sainim_Payment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    method NVARCHAR(100) NOT NULL,
    paid_at DATETIME2 NOT NULL,
    booking_id INT NOT NULL,
    CONSTRAINT FK_Payment_booking_id FOREIGN KEY (booking_id) REFERENCES sainim_Booking(booking_id)
);
GO

CREATE TABLE sainim_Ticket (
    ticket_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    price DECIMAL(12,2) NOT NULL,
    booking_id INT NOT NULL,
    show_id INT NOT NULL,
    seat_id INT NOT NULL,
    CONSTRAINT FK_Ticket_booking_id FOREIGN KEY (booking_id) REFERENCES sainim_Booking(booking_id),
    CONSTRAINT FK_Ticket_show_id FOREIGN KEY (show_id) REFERENCES sainim_Show(show_id),
    CONSTRAINT FK_Ticket_seat_id FOREIGN KEY (seat_id) REFERENCES sainim_Seat(seat_id),
    UNIQUE (show_id, seat_id)
);
GO
