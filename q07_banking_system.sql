-- Q7. Banking System (SQL Server / T-SQL)
CREATE DATABASE sainim_q7;
GO
USE sainim_q7;
GO

CREATE TABLE sainim_Branch (
    branch_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    branch_name NVARCHAR(100) NOT NULL,
    city NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Customer (
    customer_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL,
    address NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Guarantor (
    guarantor_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    guarantor_name NVARCHAR(100) NOT NULL,
    phone NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE sainim_Account (
    account_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    account_type NVARCHAR(100) NOT NULL,
    balance DECIMAL(12,2) NOT NULL,
    opened_on DATE NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT FK_Account_branch_id FOREIGN KEY (branch_id) REFERENCES sainim_Branch(branch_id),
    CHECK (account_type IN ('SAVINGS','CURRENT','FIXED_DEPOSIT')),
    CHECK (balance >= 0)
);
GO

CREATE TABLE sainim_Loan (
    loan_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    principal DECIMAL(12,2) NOT NULL,
    interest_rate DECIMAL(12,2) NOT NULL,
    start_date DATE NOT NULL,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT FK_Loan_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_Loan_branch_id FOREIGN KEY (branch_id) REFERENCES sainim_Branch(branch_id),
    CHECK (principal > 0 AND interest_rate >= 0)
);
GO

CREATE TABLE sainim_Employee (
    employee_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    employee_name NVARCHAR(100) NOT NULL,
    position NVARCHAR(100) NOT NULL,
    branch_id INT NOT NULL,
    CONSTRAINT FK_Employee_branch_id FOREIGN KEY (branch_id) REFERENCES sainim_Branch(branch_id)
);
GO

CREATE TABLE sainim_Txn (
    txn_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    txn_type NVARCHAR(100) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME2 NOT NULL,
    account_id INT NOT NULL,
    to_account_id INT NULL,
    CONSTRAINT FK_Txn_account_id FOREIGN KEY (account_id) REFERENCES sainim_Account(account_id),
    CONSTRAINT FK_Txn_to_account_id FOREIGN KEY (to_account_id) REFERENCES sainim_Account(account_id),
    CHECK (txn_type IN ('DEPOSIT','WITHDRAWAL','TRANSFER')),
    CHECK (amount > 0)
);
GO

CREATE TABLE sainim_Card (
    card_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    card_type NVARCHAR(100) NOT NULL,
    card_ref NVARCHAR(100) NOT NULL UNIQUE,
    expiry_date DATE NOT NULL,
    account_id INT NOT NULL,
    CONSTRAINT FK_Card_account_id FOREIGN KEY (account_id) REFERENCES sainim_Account(account_id)
);
GO

CREATE TABLE sainim_Repayment (
    repayment_id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    due_date DATE NOT NULL,
    amount_due DECIMAL(12,2) NOT NULL,
    paid_date DATE NULL,
    loan_id INT NOT NULL,
    CONSTRAINT FK_Repayment_loan_id FOREIGN KEY (loan_id) REFERENCES sainim_Loan(loan_id)
);
GO

CREATE TABLE sainim_CustomerAccount (
    customer_id INT NOT NULL,
    account_id INT NOT NULL,
    CONSTRAINT FK_CustomerAccount_customer_id FOREIGN KEY (customer_id) REFERENCES sainim_Customer(customer_id),
    CONSTRAINT FK_CustomerAccount_account_id FOREIGN KEY (account_id) REFERENCES sainim_Account(account_id),
    PRIMARY KEY (customer_id, account_id)
);
GO

CREATE TABLE sainim_LoanGuarantor (
    guarantor_id INT NOT NULL,
    loan_id INT NOT NULL,
    CONSTRAINT FK_LoanGuarantor_guarantor_id FOREIGN KEY (guarantor_id) REFERENCES sainim_Guarantor(guarantor_id),
    CONSTRAINT FK_LoanGuarantor_loan_id FOREIGN KEY (loan_id) REFERENCES sainim_Loan(loan_id),
    PRIMARY KEY (guarantor_id, loan_id)
);
GO
