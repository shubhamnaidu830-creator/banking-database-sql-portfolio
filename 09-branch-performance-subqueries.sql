-- ============================================================================
-- SQ9: Perform Branch Performance Analysis Using Subqueries
-- Complete SQL Script with Detailed Comments (Tasks 1–4)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ8)
USE BankingDB;


-- ============================================================================
-- TASK 1: Identify Transactions Above the Average Transaction Amount
-- ============================================================================
-- Uses a Single-Row Subquery (returns one scalar value) to compute the
-- average transaction amount across all transactions, then retrieves every
-- transaction exceeding that average.

-- Inner query check: Calculate average transaction amount
SELECT AVG(Amount) AS AverageTransactionAmount
FROM Transactions;

-- Outer query with Single-Row Subquery
SELECT *
FROM Transactions
WHERE Amount > (
    SELECT AVG(Amount)
    FROM Transactions
);


-- ============================================================================
-- TASK 2: Identify Accounts with Above-Average Balance
-- ============================================================================
-- Uses a Single-Row Subquery to find the average balance across all accounts
-- and retrieves accounts maintaining a higher balance, sorted from highest
-- balance to lowest.

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > (
    SELECT AVG(Balance)
    FROM Accounts
)
ORDER BY Balance DESC;


-- ============================================================================
-- TASK 3: Identify Deposit Accounts Using a Multi-Row Subquery
-- ============================================================================
-- Uses a Multi-Row Subquery with the IN operator: the inner query returns
-- all AccountIDs associated with 'Deposit' transactions, and the outer query
-- retrieves the matching account records from Accounts.

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE AccountID IN (
    SELECT AccountID
    FROM Transactions
    WHERE TransactionType = 'Deposit'
);


-- ============================================================================
-- TASK 4: Identify the Account with the Highest Balance
-- ============================================================================
-- Uses a Single-Row Subquery with MAX() to find the maximum balance in
-- Accounts and display the corresponding account details.

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance = (
    SELECT MAX(Balance)
    FROM Accounts
);
