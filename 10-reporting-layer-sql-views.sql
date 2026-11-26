-- ============================================================================
-- SQ10: Develop Reporting Layer Using SQL Views
-- Complete SQL Script with Detailed Comments (Tasks 1–4)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ9)
USE BankingDB;


-- ============================================================================
-- TASK 1: Create a View for High-Balance Accounts (CREATE VIEW)
-- ============================================================================
-- Creates a virtual table (View) named High_Balance_Accounts that stores the
-- SQL query retrieving all accounts with a balance greater than ₹30,000.

CREATE VIEW High_Balance_Accounts AS
SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID
FROM Accounts
WHERE Balance > 30000;


-- ============================================================================
-- TASK 2: Retrieve Data Using the View
-- ============================================================================
-- Queries the High_Balance_Accounts view directly just like a regular table
-- to inspect all accounts maintaining a balance above ₹30,000.

SELECT *
FROM High_Balance_Accounts;


-- ============================================================================
-- TASK 3: Modify the View to Include Transaction Details (CREATE OR REPLACE VIEW)
-- ============================================================================
-- Updates the existing High_Balance_Accounts view without dropping it first,
-- joining Accounts with Transactions on AccountID so analysts can see both
-- account and transaction details in one reporting layer.

CREATE OR REPLACE VIEW High_Balance_Accounts AS
SELECT
    a.AccountID,
    a.AccountType,
    a.Balance,
    a.CustomerID,
    t.TransactionID,
    t.TransactionDate,
    t.TransactionType,
    t.Amount
FROM Accounts a
INNER JOIN Transactions t
    ON a.AccountID = t.AccountID
WHERE a.Balance > 30000;


-- ============================================================================
-- TASK 4: Generate Banking Reports Using the View
-- ============================================================================
-- Retrieves a sorted report directly from the updated High_Balance_Accounts
-- view, ordered from highest account balance to lowest.

SELECT
    AccountID,
    AccountType,
    Balance,
    CustomerID,
    TransactionID,
    TransactionDate,
    TransactionType,
    Amount
FROM High_Balance_Accounts
ORDER BY Balance DESC;
