-- ============================================================================
-- SQ5: Build Customer Search System with Filtering & Sorting
-- Complete SQL Script with Detailed Comments (Examples & Activities)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ4)
USE BankingDB;


-- ============================================================================
-- TASK 1: Search Customers Based on Name Patterns (LIKE Operator)
-- ============================================================================

-- Example 1: Search customers whose first name starts with 'A'
SELECT *
FROM Customers
WHERE FirstName LIKE 'A%';

-- Example 2: Search customers whose email contains 'gmail'
SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

-- Example 3: Search customers whose last name ends with 'kar'
SELECT *
FROM Customers
WHERE LastName LIKE '%kar';

-- Activity 1: Display customers whose first name starts with 'R'
SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

-- Activity 2: Find customers whose email contains 'yahoo'
SELECT *
FROM Customers
WHERE Email LIKE '%yahoo%';

-- Activity 3: Display customers whose last name starts with 'P'
SELECT *
FROM Customers
WHERE LastName LIKE 'P%';

-- Activity 4: Search customers whose phone number ends with '99'
SELECT *
FROM Customers
WHERE Phone LIKE '%99';


-- ============================================================================
-- TASK 2: Filter Records for Selected Banking Categories (IN Operator)
-- ============================================================================

-- Example 1: Retrieve records for selected account types ('Savings', 'Current')
SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

-- Example 2: Retrieve transactions for selected transaction types ('Deposit', 'Withdrawal')
SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal');

-- Example 3: Retrieve records for selected customers (101, 102, 105)
SELECT *
FROM Customers
WHERE CustomerID IN (101, 102, 105);

-- Activity 1: Display accounts belonging to 'Salary' and 'Savings' account types
SELECT *
FROM Accounts
WHERE AccountType IN ('Salary', 'Savings');

-- Activity 2: Retrieve transactions for 'Payment' and 'Deposit' categories
SELECT *
FROM Transactions
WHERE TransactionType IN ('Payment', 'Deposit');

-- Activity 3: Display customer records for CustomerID 103 and 104
SELECT *
FROM Customers
WHERE CustomerID IN (103, 104);

-- Activity 4: Retrieve selected account records using AccountID values
SELECT *
FROM Accounts
WHERE AccountID IN (201, 203, 204);


-- ============================================================================
-- TASK 3: Generate Sorted Banking Reports (ORDER BY Clause)
-- ============================================================================

-- Example 1: Display customers in ascending alphabetical order of LastName
SELECT *
FROM Customers
ORDER BY LastName ASC;

-- Example 2: Display accounts with highest balance first
SELECT *
FROM Accounts
ORDER BY Balance DESC;

-- Example 3: Display transactions sorted by TransactionDate (newest first)
SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

-- Activity 1: Display customers sorted by FirstName
SELECT *
FROM Customers
ORDER BY FirstName ASC;

-- Activity 2: Display accounts sorted by AccountType
SELECT *
FROM Accounts
ORDER BY AccountType ASC;

-- Activity 3: Display transactions sorted by Amount in descending order
SELECT *
FROM Transactions
ORDER BY Amount DESC;

-- Activity 4: Display customers sorted by DateOfBirth
SELECT *
FROM Customers
ORDER BY DateOfBirth ASC;


-- ============================================================================
-- TASK 4: Control Result Size for Faster Review (LIMIT & OFFSET Clauses)
-- ============================================================================

-- Example 1: Display only top 5 highest balance accounts
SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

-- Example 2: Display first 3 customer records
SELECT *
FROM Customers
LIMIT 3;

-- Example 3: Skip initial 3 transaction records and display next 5 records
SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

-- Activity 1: Display top 3 transactions with highest amount
SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 3;

-- Activity 2: Retrieve only 4 customer records
SELECT *
FROM Customers
LIMIT 4;

-- Activity 3: Skip first 2 account records and display next 3 records
SELECT *
FROM Accounts
LIMIT 3 OFFSET 2;

-- Activity 4: Display top 5 latest transactions
SELECT *
FROM Transactions
ORDER BY TransactionDate DESC
LIMIT 5;


-- ============================================================================
-- TASK 5: Build Customer Search Reports for Banking Staff (Combined Queries)
-- ============================================================================

-- Report 1: Display Savings account customers sorted by highest Balance first
SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

-- Report 2: Search customers whose first name starts with 'S' and limit to 5 results
SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

-- Report 3: Display Deposit and Withdrawal transactions sorted from latest to oldest
SELECT *
FROM Transactions
WHERE TransactionType IN ('Deposit', 'Withdrawal')
ORDER BY TransactionDate DESC;
