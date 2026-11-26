-- ============================================================================
-- SQ2: Secure Banking Data Model Implementation & Banking Business Rules Enforcement
-- ============================================================================

-- Select the BankingDB database created in Lab 1 (SQ1)
USE BankingDB;


-- ============================================================================
-- TASK 1: Create New Tables using CREATE TABLE
-- ============================================================================

-- 1. Create Accounts Table (stores bank account details)
CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10, 2)
);

-- 2. Create Transactions Table (stores account transaction records)
CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10, 2),
    TransactionType VARCHAR(20)
);

-- 3. Create Branches Table (stores bank branch details)
CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

-- 4. Create AccountBranches Table (initial junction table created in Task 1)
CREATE TABLE AccountBranches (
    AssignmentDate DATE
);

-- 5. Create Loans Table (stores customer loan details)
CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10, 2),
    InterestRate DECIMAL(5, 2),
    StartDate DATE,
    EndDate DATE
);


-- ============================================================================
-- TASK 2: Modify Table Structure using ALTER
-- ============================================================================

-- 1. Add DateOfBirth column to the existing Customers table
ALTER TABLE Customers
ADD DateOfBirth DATE;

-- 2. Modify Phone column size in Customers to accommodate country codes
ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

-- 3. Add CHECK constraint on Accounts to enforce minimum balance rule (>= 1000)
ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);


-- ============================================================================
-- TASK 3: Delete Tables using DROP
-- ============================================================================

-- Permanently remove the AccountBranches table as it is no longer required
DROP TABLE AccountBranches;


-- ============================================================================
-- TASK 4: Apply Constraints for Banking Business Rules (Examples & Activity)
-- ============================================================================

-- 1. Add Primary Key constraints to uniquely identify records in each table

ALTER TABLE Branches
ADD PRIMARY KEY (BranchID);

ALTER TABLE Accounts
ADD PRIMARY KEY (AccountID);

ALTER TABLE Transactions
ADD PRIMARY KEY (TransactionID);

ALTER TABLE Loans
ADD PRIMARY KEY (LoanID);

-- 2. Enforce NOT NULL on FirstName so every customer must have a first name
ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

-- 3. Enforce UNIQUE constraint on Email to prevent duplicate customer emails
ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

-- 4. Add Foreign Key columns required for table relationships (Task 4 Activity)
ALTER TABLE Accounts
ADD CustomerID INT,
ADD BranchID INT;

ALTER TABLE Transactions
ADD AccountID INT;

ALTER TABLE Loans
ADD CustomerID INT;

-- 5. Establish Foreign Key relationships across tables:

-- Activity 1: Accounts -> Connect with Customers (One-to-Many)
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

-- Activity 2: Accounts -> Connect with Branches (One-to-Many)
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branches
FOREIGN KEY (BranchID)
REFERENCES Branches(BranchID);

-- Activity 3: Transactions -> Connect with Accounts (One-to-Many)
ALTER TABLE Transactions
ADD CONSTRAINT FK_Transactions_Accounts
FOREIGN KEY (AccountID)
REFERENCES Accounts(AccountID);

-- Activity 4: Loans -> Connect with Customers (One-to-Many)
ALTER TABLE Loans
ADD CONSTRAINT FK_Loans_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);


-- ============================================================================
-- VERIFICATION: Inspect Table Structures using DESCRIBE
-- ============================================================================
DESCRIBE Customers;
DESCRIBE Branches;
DESCRIBE Accounts;
DESCRIBE Transactions;
DESCRIBE Loans;
