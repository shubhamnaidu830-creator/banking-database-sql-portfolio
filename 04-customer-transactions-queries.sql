-- ============================================================================
-- SQ4: Investigate Customer Transactions Using SQL Queries
-- Complete SQL Script with Detailed Comments (Examples & Activities)
-- ============================================================================

-- Select the BankingDB database created and populated in Labs 1–3 (SQ1–SQ3)
USE BankingDB;


-- ============================================================================
-- TASK 1: Review Customer Banking Information
-- ============================================================================

-- Example 1: View complete customer information
SELECT * FROM Customers;

-- Example 2: View only required customer details (names, email, phone)
SELECT FirstName, LastName, Email, Phone
FROM Customers;

-- Activity: Retrieve only AccountID, AccountType, and Balance from Accounts
SELECT AccountID, AccountType, Balance
FROM Accounts;


-- ============================================================================
-- TASK 2: Investigate Specific Customer Transactions
-- ============================================================================

-- Example 1: Retrieve customers with Savings accounts
SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

-- Example 2: Retrieve accounts with balance greater than 25000
SELECT *
FROM Accounts
WHERE Balance > 25000;

-- Example 3: Retrieve transactions between 5000 and 20000
SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

-- Example 4: Retrieve records for selected customers (101, 102, 103)
SELECT *
FROM Customers
WHERE CustomerID IN (101, 102, 103);

-- Example 5: Search customers whose first name starts with 'R'
SELECT *
FROM Customers
WHERE FirstName LIKE 'R%';

-- Activity 1: Retrieve all Current account records
SELECT *
FROM Accounts
WHERE AccountType = 'Current';

-- Activity 2: Find accounts with balance less than 15000
SELECT *
FROM Accounts
WHERE Balance < 15000;

-- Activity 3: Display transactions between 1000 and 10000
SELECT *
FROM Transactions
WHERE Amount BETWEEN 1000 AND 10000;

-- Activity 4: Retrieve customer records for CustomerID 104 and 105
SELECT *
FROM Customers
WHERE CustomerID IN (104, 105);

-- Activity 5: Display customers whose last name starts with 'S'
SELECT *
FROM Customers
WHERE LastName LIKE 'S%';


-- ============================================================================
-- TASK 3: Generate Banking Reports for Management
-- ============================================================================

-- Example 1: Display customers in ascending alphabetical order by FirstName
SELECT *
FROM Customers
ORDER BY FirstName ASC;

-- Example 2: Display accounts with highest balance first
SELECT *
FROM Accounts
ORDER BY Balance DESC;

-- Example 3: Retrieve unique account types
SELECT DISTINCT AccountType
FROM Accounts;

-- Example 4: Display top 3 highest balance accounts
SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

-- Example 5: Skip initial 2 transaction records and display next 5 records
SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

-- Activity 1: Display customers sorted by LastName
SELECT *
FROM Customers
ORDER BY LastName ASC;

-- Activity 2: Retrieve top 5 transactions with highest amount
SELECT *
FROM Transactions
ORDER BY Amount DESC
LIMIT 5;

-- Activity 3: Display unique transaction types
SELECT DISTINCT TransactionType
FROM Transactions;

-- Activity 4: Skip the first 3 transaction records and display the next 4 records
SELECT *
FROM Transactions
LIMIT 4 OFFSET 3;


-- ============================================================================
-- TASK 4: Identify Missing Banking Information
-- ============================================================================

-- Example 1: Find customers without phone numbers
SELECT *
FROM Customers
WHERE Phone IS NULL;

-- Example 2: Find customers having email addresses
SELECT *
FROM Customers
WHERE Email IS NOT NULL;

-- Activity 1: Find customers without email addresses
SELECT *
FROM Customers
WHERE Email IS NULL;

-- Activity 2: Display all accounts where balance information is available
SELECT *
FROM Accounts
WHERE Balance IS NOT NULL;


-- ============================================================================
-- TASK 5: Categorize Customer Accounts Based on Balance
-- ============================================================================

-- Example 1: Categorize accounts using Balance thresholds
SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

-- Activity: Categorize transactions as High, Medium, or Low based on Amount
SELECT TransactionID,
       Amount,
       CASE
           WHEN Amount >= 10000 THEN 'High Transaction'
           WHEN Amount >= 5000 THEN 'Medium Transaction'
           ELSE 'Low Transaction'
       END AS TransactionCategory
FROM Transactions;


-- ============================================================================
-- TASK 6: Analyze Customer Transactions Using Window Functions
-- ============================================================================

-- Example 1: Assign rank based on account balance (highest balance = rank 1)
SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

-- Example 2: Calculate running total of transactions ordered by TransactionDate
SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

-- Example 3: Display overall average transaction amount alongside each row
SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

-- Activity 1: Rank customers based on account balance
SELECT CustomerID,
       AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS CustomerBalanceRank
FROM Accounts;

-- Activity 2: Generate running total for account balances
SELECT AccountID,
       Balance,
       SUM(Balance) OVER (ORDER BY AccountID) AS RunningBalanceTotal
FROM Accounts;

-- Activity 3: Display maximum transaction amount using a window function
SELECT TransactionID,
       Amount,
       MAX(Amount) OVER () AS MaxTransactionAmount
FROM Transactions;
