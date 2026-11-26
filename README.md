# Banking Database SQL Portfolio (`BankingDB`)

An end-to-end SQL portfolio project covering database setup, relational schema design, data manipulation, filtering and sorting, aggregations, window functions, table joins, subqueries, and reporting views built around a banking management system (`BankingDB`).

## Key Skills & SQL Concepts Demonstrated
- **DDL & Schema Design:** `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, `DROP TABLE`, `DESCRIBE`, appropriate data types (`INT`, `VARCHAR`, `DECIMAL`, `DATE`)
- **Data Integrity & Constraints:** `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `CHECK`
- **DML Operations:** `INSERT INTO`, `UPDATE`, `DELETE`, `SET SQL_SAFE_UPDATES`, referential integrity handling
- **Data Retrieval & Search:** `SELECT`, `WHERE`, `BETWEEN`, `IN`, `LIKE`, `DISTINCT`, `IS NULL` / `IS NOT NULL`, `ORDER BY`, `LIMIT` & `OFFSET`
- **Conditional Logic & Functions:** `CASE` expressions; String, Math, Date, and Comparison built-in functions
- **Aggregations & Grouping:** `SUM`, `AVG`, `MAX`, `MIN`, `COUNT`, `GROUP BY`, `HAVING`
- **Window Functions:** `OVER()`, `PARTITION BY`, `RANK()`, `DENSE_RANK()`, `ROW_NUMBER()`, cumulative running totals, `LAG()`, `LEAD()`
- **Relational Queries & Views:** `INNER JOIN`, `LEFT JOIN`, single-row and multi-row subqueries, `CREATE VIEW`, `CREATE OR REPLACE VIEW`

## Repository Structure
- `01-setup-banking-database.sql` — Database initialization and `Customers` table setup
- `02-secure-banking-data-model.sql` — Multi-table schema, `ALTER` modifications, and constraint enforcement
- `03-banking-dml-insert-update-delete.sql` — Sample record insertion, updates, and safe deletions
- `04-customer-transactions-queries.sql` — Transaction investigation, `CASE` bucketing, and initial window queries
- `05-customer-search-filtering-sorting.sql` — Pattern search (`LIKE`), category filters (`IN`), sorting, and pagination
- `06-banking-aggregations-reports.sql` — Built-in functions and summary reports with `GROUP BY` and `HAVING`
- `07-loan-risk-window-functions.sql` — Loan ranking, partitioning, running totals, and `LAG`/`LEAD` comparisons
- `08-transaction-reports-joins.sql` — Account and transaction reporting using `INNER JOIN` and `LEFT JOIN`
- `09-branch-performance-subqueries.sql` — Threshold and membership analysis using subqueries
- `10-reporting-layer-sql-views.sql` — Reusable reporting views for high-balance accounts and transactions

## How to Run
1. Install **MySQL 8.0+** and open **MySQL Workbench** (or your preferred SQL client).
2. Run the scripts in numerical order (`01` through `10`) so tables, constraints, and seed records are created before dependent queries execute.

## Author
**C Shubham Naidu**  
GitHub: `https://github.com/shubhamnaidu830-creator/banking-database-sql-portfolio`
