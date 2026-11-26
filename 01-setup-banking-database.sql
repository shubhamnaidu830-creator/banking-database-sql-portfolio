-- ============================================================================
-- SQ1: Set Up Banking Database & Explore Table Structure
-- ============================================================================

-- ============================================================================
-- TASK 1 & TASK 2: Installing MySQL & Connecting to SQL Database Environment
-- ============================================================================
-- 1. Install MySQL Community Server & MySQL Workbench.
-- 2. Open MySQL Workbench and connect to Local Instance MySQL using your root
--    password to open the SQL Editor workspace.


-- ============================================================================
-- TASK 3: Create Database & View Available Databases
-- ============================================================================

-- 1. Create a dedicated database named BankingDB
CREATE DATABASE BankingDB;

-- 2. Select BankingDB so all subsequent tables and queries run inside it
USE BankingDB;

-- 3. Display all available databases on the MySQL server
SHOW DATABASES;


-- ============================================================================
-- TASK 4: Create Banking Tables (Customers Table)
-- ============================================================================
-- Common SQL Data Types used in BankingDB:
--   INT          : Whole numbers (CustomerID, AccountID)
--   VARCHAR(n)   : Variable-length text up to n characters (names, email, phone)
--   DECIMAL(p,s) : Exact decimal numbers for money (Balance, LoanAmount)
--   DATE         : Calendar dates in YYYY-MM-DD format (AccountCreationDate)

-- Option A: Basic Customers table structure shown in Task 4
/*
CREATE TABLE Customers (
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);
*/

-- Option B: Complete Customers table structure with PRIMARY KEY and AccountCreationDate
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

-- Verify available tables inside BankingDB
SHOW TABLES;


-- ============================================================================
-- TASK 5: Explore Table Structure Using DESCRIBE
-- ============================================================================
-- Displays the complete structure of the Customers table:
--   Field   : Column name
--   Type    : Data type (INT, VARCHAR, DATE, etc.)
--   Null    : Whether NULL (empty) values are allowed (YES / NO)
--   Key     : Key constraints such as PRI (Primary Key) or MUL (Foreign Key)
--   Default : Default value when none is provided
--   Extra   : Additional attributes such as AUTO_INCREMENT

DESCRIBE Customers;


-- ============================================================================
-- TASK 6: Identify Rows and Columns (Verification)
-- ============================================================================
-- Columns define the vertical attributes/schema of the table
-- (CustomerID, FirstName, LastName, Email, Phone, AccountCreationDate).
-- Rows represent individual horizontal records stored inside the table.

SELECT * FROM Customers;
