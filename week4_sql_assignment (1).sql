-- ============================================================
-- Week 4 Assignment: Advanced SQL Queries and Aggregations
-- Database: sales
-- ============================================================

USE sales;

-- ------------------------------------------------------------
-- Question 1: Total payment amount for each payment date
-- SUM() adds up the payments on each date, GROUP BY makes one row
-- per date, and LIMIT 5 keeps only the 5 latest dates.
-- ------------------------------------------------------------
SELECT paymentDate,
       SUM(amount) AS totalAmount
FROM payments
GROUP BY paymentDate
ORDER BY paymentDate DESC
LIMIT 5;

-- ------------------------------------------------------------
-- Question 2: Average credit limit of each customer
-- Grouped by customer name and country.
-- ------------------------------------------------------------
SELECT customerName,
       country,
       AVG(creditLimit) AS averageCreditLimit
FROM customers
GROUP BY customerName, country;

-- ------------------------------------------------------------
-- Question 3: Total price of products ordered
-- Total price = quantityOrdered * priceEach, summed per group.
-- Grouped by product code and quantity ordered.
-- ------------------------------------------------------------
SELECT productCode,
       quantityOrdered,
       SUM(quantityOrdered * priceEach) AS totalPrice
FROM orderdetails
GROUP BY productCode, quantityOrdered;

-- ------------------------------------------------------------
-- Question 4: Highest payment amount for each check number
-- ------------------------------------------------------------
SELECT checkNumber,
       MAX(amount) AS highestAmount
FROM payments
GROUP BY checkNumber;

-- ------------------------------------------------------------
-- Troubleshooting (optional)
-- ------------------------------------------------------------
-- DESCRIBE orderdetails;   -- check exact column names
-- DESCRIBE customers;
-- DESCRIBE payments;
