-- ============================================================================
-- SQ6: Generate Banking Summary Reports Using Aggregations
-- Complete SQL Script with Detailed Comments (Tasks 1–4)
-- ============================================================================

-- Select the BankingDB database created and populated in earlier labs (SQ1–SQ5)
USE BankingDB;


-- ============================================================================
-- TASK 1: Apply String, Math, Date, and Comparison Built-In Functions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. String Functions (clean and format customer text values)
-- ----------------------------------------------------------------------------

-- 1a. Display customer table
SELECT * FROM Customers;

-- 1b. Display all customer FirstName in uppercase
SELECT
    FirstName,
    UPPER(FirstName) AS UpperCaseName
FROM Customers;

-- 1c. Display all customer FirstName in lowercase
SELECT
    FirstName,
    LOWER(FirstName) AS LowerCaseName
FROM Customers;

-- 1d. Find the total number of characters in each customer FirstName
SELECT
    FirstName,
    LENGTH(FirstName) AS NameLength
FROM Customers;

-- 1e. Display only the first three characters of customer FirstName
SELECT
    FirstName,
    LEFT(FirstName, 3) AS Initials
FROM Customers;

-- 1f. Combine customer's FirstName with LastName
SELECT
    CONCAT(FirstName, ' - ', LastName) AS FullName
FROM Customers;


-- ----------------------------------------------------------------------------
-- 2. Math Functions (perform financial calculations)
-- ----------------------------------------------------------------------------

-- 2a. ROUND(): Rounds a decimal number to the nearest whole number
SELECT ROUND(1256.75) AS Rounded_Value;

-- 2b. CEIL(): Returns the smallest integer greater than or equal to a number
SELECT CEIL(1256.25) AS Ceiling_Value;

-- 2c. FLOOR(): Returns the largest integer less than or equal to a number
SELECT FLOOR(1256.75) AS Floor_Value;

-- 2d. ABS(): Returns the absolute (positive) value of a number
SELECT ABS(-2500) AS Absolute_Value;

-- 2e. MOD(): Returns the remainder after dividing one number by another
SELECT MOD(25, 4) AS Remainder;


-- ----------------------------------------------------------------------------
-- 3. Date Functions (analyze dates and time)
-- ----------------------------------------------------------------------------

-- 3a. Display customer table
SELECT * FROM Customers;

-- 3b. Display the current system date
SELECT CURDATE();

-- 3c. Display the current system date and time
SELECT NOW();

-- 3d. Display the Birth year of each customer
SELECT
    CustomerID,
    YEAR(DateOfBirth) AS BirthYear
FROM Customers;

-- 3e. Display the Birth month of each customer
SELECT
    CustomerID,
    MONTH(DateOfBirth) AS BirthMonth
FROM Customers;

-- 3f. Calculate the number of days since BirthDate
SELECT
    CustomerID,
    DATEDIFF(CURDATE(), DateOfBirth) AS Days
FROM Customers;


-- ----------------------------------------------------------------------------
-- 4. Comparison Functions (evaluate conditions and handle NULL values)
-- ----------------------------------------------------------------------------

-- 4a. Categorize customers as Adult or Young based on their birth year
SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995, 'Adult', 'Young') AS Category
FROM Customers;

-- 4b. Display 'Not Available' if a phone number is NULL
SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

-- 4c. Find the latest birth date among given dates
SELECT GREATEST(
    '2000-09-20',
    '1995-06-18',
    '1997-09-12',
    '1993-11-25'
) AS LatestBirthDate;

-- 4d. Find the earliest birth date among given dates
SELECT LEAST(
    '2000-09-20',
    '1995-06-18',
    '1997-09-12',
    '1993-11-25'
) AS EarliestBirthDate;

-- 4e. Compare two customer names (returns NULL if FirstName equals 'Priya')
SELECT
    FirstName,
    NULLIF(FirstName, 'Priya') AS Result
FROM Customers;


-- ============================================================================
-- TASK 2: Analyze Overall Banking Performance (Aggregate Functions)
-- ============================================================================

-- 1. Calculate the total balance maintained across all customer accounts
SELECT SUM(Balance) AS total_balance
FROM Accounts;

-- 2. Calculate the average balance maintained across all customer accounts
SELECT AVG(Balance) AS average_balance
FROM Accounts;

-- 3. Identify the highest balance maintained in any customer account
SELECT MAX(Balance) AS highest_balance
FROM Accounts;

-- 4. Identify the lowest balance maintained in any customer account
SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

-- 5. Determine the total number of customer accounts available in the system
SELECT COUNT(*) AS total_accounts
FROM Accounts;


-- ============================================================================
-- TASK 3: Analyze Account-Wise Performance (GROUP BY Clause)
-- ============================================================================

-- 1. Calculate total account balance for each AccountType
SELECT
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;


-- ============================================================================
-- TASK 4: Identify High-Performing Categories (HAVING Clause)
-- ============================================================================

-- 1. Identify account types whose total customer deposits exceed 25,000
SELECT
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;
