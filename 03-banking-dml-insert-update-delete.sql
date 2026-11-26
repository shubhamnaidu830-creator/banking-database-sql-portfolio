-- ============================================================================
-- SQ3: Initialize Banking Data with Insert, Update & Delete Operations
-- ============================================================================

-- Select the BankingDB database created and structured in Labs 1 & 2 (SQ1 & SQ2)
USE BankingDB;


-- ============================================================================
-- TASK 1: Insert Banking Records (Examples & Activity)
-- ============================================================================
-- Activity Requirement:
-- Insert 4 records in Customers and Accounts tables, and 5 records in the
-- rest of the tables (Branches, Transactions, Loans) in BankingDB.
-- Note: Parent tables (Customers, Branches) are populated before child tables
-- (Accounts, Transactions, Loans) to satisfy Foreign Key constraints.

-- 1. Insert 5 records into Branches table (Parent table for Accounts)
INSERT INTO Branches (BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
    (1, 'Main Central Branch', '101 MG Road, Mumbai', '02223456789'),
    (2, 'Andheri West Branch', '204 Link Road, Mumbai', '02226789012'),
    (3, 'Koregaon Park Branch', '12 North Main Road, Pune', '02026123456'),
    (4, 'Indiranagar Branch', '88 100 Feet Road, Bengaluru', '08025234567'),
    (5, 'Banjara Hills Branch', '45 Road No. 12, Hyderabad', '04023345678');

-- 2. Insert 4 records into Customers table (Includes Task 1 Example + 3 Activity rows)
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
    (101, 'Rahul', 'Sharma', 'rahul@gmail.com', '9876543210', '1998-04-15'),
    (102, 'Priya', 'Patel', 'priya.patel@gmail.com', '9823456781', '1995-08-22'),
    (103, 'Amit', 'Verma', 'amit.verma@gmail.com', '9811223344', '1992-11-10'),
    (104, 'Sneha', 'Nair', 'sneha.nair@gmail.com', '9845012345', '1999-01-30');

-- 3. Insert 4 records into Accounts table (Includes Task 1 Example + AccountID 202 for Task 3)
-- Note: Balance values satisfy the CHECK (Balance >= 1000) rule from SQ2.
INSERT INTO Accounts (AccountID, CustomerID, BranchID, AccountType, Balance)
VALUES
    (201, 101, 1, 'Savings', 25000.00),
    (202, 102, 2, 'Current', 40000.00),
    (203, 103, 3, 'Savings', 18500.00),
    (204, 104, 4, 'Savings', 62000.00);

-- 4. Insert 5 records into Transactions table (Includes TransactionID 302 for Task 3)
INSERT INTO Transactions (TransactionID, AccountID, TransactionDate, Amount, TransactionType)
VALUES
    (301, 201, '2026-03-01', 5000.00, 'Deposit'),
    (302, 201, '2026-03-03', 1500.00, 'Withdrawal'),
    (303, 202, '2026-03-05', 12000.00, 'Deposit'),
    (304, 203, '2026-03-07', 3500.00, 'Transfer'),
    (305, 204, '2026-03-10', 20000.00, 'Deposit');

-- 5. Insert 5 records into Loans table
INSERT INTO Loans (LoanID, CustomerID, LoanAmount, InterestRate, StartDate, EndDate)
VALUES
    (401, 101, 500000.00, 8.50, '2025-01-15', '2030-01-15'),
    (402, 102, 250000.00, 9.25, '2025-06-01', '2028-06-01'),
    (403, 103, 150000.00, 10.00, '2026-01-10', '2028-01-10'),
    (404, 104, 800000.00, 8.00, '2024-09-01', '2031-09-01'),
    (405, 101, 100000.00, 11.50, '2026-02-20', '2027-02-20');

-- Verify inserted records across all tables
SELECT * FROM Branches;
SELECT * FROM Customers;
SELECT * FROM Accounts;
SELECT * FROM Transactions;
SELECT * FROM Loans;


-- ============================================================================
-- TASK 2: Update Existing Banking Records (Examples & Activity)
-- ============================================================================

-- Disable safe update mode if required by MySQL Workbench
SET SQL_SAFE_UPDATES = 0;

-- Example 1: Update Customer Phone Number for CustomerID 101
UPDATE Customers
SET Phone = '9999999999'
WHERE CustomerID = 101;

-- Verify Updated Customer Record
SELECT * FROM Customers
WHERE CustomerID = 101;

-- Example 2: Update Customer Email Address for CustomerID 101
UPDATE Customers
SET Email = 'rahul.sharma@gmail.com'
WHERE CustomerID = 101;

-- Verify Updated Customer Record
SELECT * FROM Customers
WHERE CustomerID = 101;

-- Activity 1: Modify the balance of AccountID 201 to 30000
UPDATE Accounts
SET Balance = 30000.00
WHERE AccountID = 201;

-- Activity 2: Verify all updated records using SELECT queries
SELECT * FROM Accounts
WHERE AccountID = 201;

SELECT * FROM Customers;
SELECT * FROM Accounts;


-- ============================================================================
-- TASK 3: Delete Banking Records and Verify Data (Examples & Activity)
-- ============================================================================

-- 1. Delete Transaction Record with TransactionID 302
DELETE FROM Transactions
WHERE TransactionID = 302;

-- Verify remaining Transaction records
SELECT * FROM Transactions;

-- 2. Delete Account Record with AccountID 202
-- (Note: Delete any dependent child rows in Transactions first if FK restricts deletion)
DELETE FROM Transactions
WHERE AccountID = 202;

DELETE FROM Accounts
WHERE AccountID = 202;

-- Verify remaining Account records
SELECT * FROM Accounts;
