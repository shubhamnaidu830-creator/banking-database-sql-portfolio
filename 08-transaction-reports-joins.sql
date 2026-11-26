-- ============================================================================
-- SQ8: Create Transaction Reports Using Table Joins
-- Complete SQL Script with Detailed Comments (Tasks 1–4)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ7)
USE BankingDB;


-- ============================================================================
-- TASK 1: Generate Accounts Transaction Reports (INNER JOIN)
-- ============================================================================
-- Combines Accounts and Transactions using the common column AccountID.
-- INNER JOIN returns only matching records from both tables (accounts that
-- have at least one transaction).

SELECT
    a.AccountID,
    a.AccountType,
    a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
    ON a.AccountID = t.AccountID;


-- ============================================================================
-- TASK 2: Display All Accounts Including Those Without Transactions (LEFT JOIN)
-- ============================================================================
-- Returns all records from the left table (Accounts) and matching records from
-- the right table (Transactions). Accounts with no transactions still appear
-- with NULL values in the transaction columns.

SELECT
    a.AccountID,
    a.AccountType,
    a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
LEFT JOIN Transactions t
    ON a.AccountID = t.AccountID;


-- ============================================================================
-- TASK 3: Generate Deposit Transaction Reports (INNER JOIN + WHERE)
-- ============================================================================
-- Joins Accounts and Transactions and filters the combined records using the
-- WHERE clause to display only 'Deposit' transactions.

SELECT
    a.AccountID,
    a.AccountType,
    a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
    ON a.AccountID = t.AccountID
WHERE t.TransactionType = 'Deposit';


-- ============================================================================
-- TASK 4: Generate High Balance Account Transaction Reports (JOIN + WHERE + ORDER BY)
-- ============================================================================
-- Combines Accounts and Transactions, filters for premium accounts with a
-- balance greater than 30,000, and sorts the report from highest balance
-- to lowest.

SELECT
    a.AccountID,
    a.AccountType,
    a.Balance,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
    ON a.AccountID = t.AccountID
WHERE a.Balance > 30000
ORDER BY a.Balance DESC;
