-- Q8. Online Food Delivery System (SQL Server / T-SQL)
CREATE DATABASE sainim_q8;
GO
USE sainim_q8;
GO

CREATE TABLE sainim_Restaurant (
    restaurant_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    restaurant_name NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Customer (
    customer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Rider (
    rider_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    rider_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    vehicle_no NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Coupon (
    coupon_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    code NVARCHAR(100) NOT NULL UNIQUE,
    discount_percent DECIMAL(12,2) NOT NULL,
    valid_until DATE NOT NULL,
    CHECK (discount_percent BETWEEN 0 AND 100)
);
GO

CREATE TABLE sainim_MenuItem (
    item_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    item_name NVARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    is_available BIT NOT NULL,
    restaurant_id INT NOT NULL,
    CONSTRAINT FK_MenuItem_restaurant_id FOREIGN KEY (restaurant_id) REFERENCES sainim_Restaurant(restaurant_id),
    CHECK (price > 0)
);
GO

CREATE TABLE sainim_Address (
    address_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    label NVARCHAR(100) NOT NULL,
    street NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL,
    customer_id INT NOT NULL,
    CONSTRAINT FK_Address_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id)
);
GO

CREATE TABLE sainim_Orders (
    order_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    ordered_at DATETIME2 NOT NULL,
    status NVARCHAR(100) NOT NULL,
    restaurant_id INT NOT NULL,
    customer_id INT NOT NULL,
    address_id INT NOT NULL,
    rider_id INT NULL,
    coupon_id INT NULL,
    CONSTRAINT FK_Orders_restaurant_id FOREIGN KEY (restaurant_id) REFERENCES sainim_Restaurant(restaurant_id),
    CONSTRAINT FK_Orders_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_Orders_address_id FOREIGN KEY (address_id) REFERENCES sainim_Address(address_id),
    CONSTRAINT FK_Orders_rider_id FOREIGN KEY (rider_id) REFERENCES sainim_Rider(rider_id),
    CONSTRAINT FK_Orders_coupon_id FOREIGN KEY (coupon_id) REFERENCES sainim_Coupon(coupon_id),
    CHECK (status IN ('PLACED','PREPARED','PICKED_UP','DELIVERED','CANCELLED'))
);
GO

CREATE TABLE sainim_OrderItem (
    order_item_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    CONSTRAINT FK_OrderItem_order_id FOREIGN KEY (order_id) REFERENCES sainim_Orders(order_id),
    CONSTRAINT FK_OrderItem_item_id FOREIGN KEY (item_id) REFERENCES sainim_MenuItem(item_id),
    CHECK (quantity > 0)
);
GO

CREATE TABLE sainim_Payment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    method NVARCHAR(100) NOT NULL,
    status NVARCHAR(100) NOT NULL,
    order_id INT NOT NULL,
    CONSTRAINT FK_Payment_order_id FOREIGN KEY (order_id) REFERENCES sainim_Orders(order_id)
);
GO

CREATE TABLE sainim_Rating (
    rating_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    score INT NOT NULL,
    review NVARCHAR(100) NULL,
    order_id INT NOT NULL,
    CONSTRAINT FK_Rating_order_id FOREIGN KEY (order_id) REFERENCES sainim_Orders(order_id),
    CHECK (score BETWEEN 1 AND 5),
    UNIQUE (order_id)
);
GO
