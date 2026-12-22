-- Q3. Online Shopping System (SQL Server / T-SQL)
CREATE DATABASE sainim_q3;
GO
USE sainim_q3;
GO

CREATE TABLE sainim_Customer (
    customer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Seller (
    seller_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    seller_name NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Category (
    category_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL UNIQUE
);
GO

CREATE TABLE sainim_Address (
    address_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    street NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL,
    postal_code NVARCHAR(100) NOT NULL,
    customer_id INT NOT NULL,
    CONSTRAINT FK_Address_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id)
);
GO

CREATE TABLE sainim_Product (
    product_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    product_name NVARCHAR(100) NOT NULL,
    price DECIMAL(12,2) NOT NULL,
    stock INT NOT NULL,
    category_id INT NOT NULL,
    seller_id INT NOT NULL,
    CONSTRAINT FK_Product_category_id FOREIGN KEY (category_id) REFERENCES sainim_Category(category_id),
    CONSTRAINT FK_Product_seller_id FOREIGN KEY (seller_id) REFERENCES sainim_Seller(seller_id),
    CHECK (price >= 0 AND stock >= 0)
);
GO

CREATE TABLE sainim_Orders (
    order_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    order_date DATETIME2 NOT NULL,
    status NVARCHAR(100) NOT NULL,
    customer_id INT NOT NULL,
    address_id INT NOT NULL,
    CONSTRAINT FK_Orders_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_Orders_address_id FOREIGN KEY (address_id) REFERENCES sainim_Address(address_id)
);
GO

CREATE TABLE sainim_Review (
    review_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    rating INT NOT NULL,
    comment NVARCHAR(100) NULL,
    review_date DATE NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    CONSTRAINT FK_Review_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_Review_product_id FOREIGN KEY (product_id) REFERENCES sainim_Product(product_id),
    CHECK (rating BETWEEN 1 AND 5),
    UNIQUE (customer_id, product_id)
);
GO

CREATE TABLE sainim_OrderItem (
    item_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2) NOT NULL,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    CONSTRAINT FK_OrderItem_order_id FOREIGN KEY (order_id) REFERENCES sainim_Orders(order_id),
    CONSTRAINT FK_OrderItem_product_id FOREIGN KEY (product_id) REFERENCES sainim_Product(product_id),
    CHECK (quantity > 0),
    UNIQUE (order_id, product_id)
);
GO

CREATE TABLE sainim_Payment (
    payment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    amount DECIMAL(12,2) NOT NULL,
    method NVARCHAR(100) NOT NULL,
    paid_at DATETIME2 NOT NULL,
    order_id INT NOT NULL,
    CONSTRAINT FK_Payment_order_id FOREIGN KEY (order_id) REFERENCES sainim_Orders(order_id),
    CHECK (amount > 0)
);
GO
