-- ============================================================================
-- SQ7: Analyze Loan Risk Using Window Functions
-- Complete SQL Script with Detailed Comments (Tasks 1–8)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ6)
USE BankingDB;


-- ============================================================================
-- TASK 1: Understanding OVER()
-- ============================================================================
-- General Syntax of a Window Function:
-- Window_Function() OVER (
--     [PARTITION BY partition_column]
--     ORDER BY order_column
-- )
-- Unlike GROUP BY, OVER() performs calculations across rows while preserving
-- every individual loan record in the result set.


-- ============================================================================
-- TASK 2: Rank Customer Loans Using RANK()
-- ============================================================================
-- Assigns a rank to each loan based on LoanAmount (highest loan = Rank 1).
-- If duplicate LoanAmounts exist, they share the same rank and the next rank
-- number is skipped (e.g., 1, 2, 2, 4).

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    RANK() OVER (
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;


-- ============================================================================
-- TASK 3: Rank Customer Loans Using DENSE_RANK()
-- ============================================================================
-- Assigns consecutive rankings based on LoanAmount without skipping rank
-- numbers when duplicate values occur (e.g., 1, 2, 2, 3).

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER (
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;


-- ============================================================================
-- TASK 4: Assign Row Numbers Using ROW_NUMBER()
-- ============================================================================
-- Assigns a unique sequential integer (1, 2, 3, 4...) to every loan record
-- ordered by LoanAmount descending, even if two loans have the same amount.

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER (
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;


-- ============================================================================
-- TASK 5: Understanding PARTITION BY
-- ============================================================================
-- Divides the result set into logical partitions by CustomerID and restarts
-- the ROW_NUMBER() sequence independently within each customer group.

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER (
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;


-- ============================================================================
-- TASK 6: Calculate Running Total Using SUM() OVER()
-- ============================================================================
-- Calculates the cumulative (running) total of LoanAmount ordered from
-- highest loan amount to lowest while keeping all individual rows visible.

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    SUM(LoanAmount) OVER (
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;


-- ============================================================================
-- TASK 7: Compare Previous Loan Records Using LAG()
-- ============================================================================
-- Retrieves the LoanAmount from the immediately preceding row (ordered by
-- LoanAmount DESC) to compare consecutive loan records.

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER (
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;


-- ============================================================================
-- TASK 8: Compare Next Loan Records Using LEAD()
-- ============================================================================
-- Retrieves the LoanAmount from the immediately following row (ordered by
-- LoanAmount DESC) to compare current loans with subsequent records.

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LEAD(LoanAmount) OVER (
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;
