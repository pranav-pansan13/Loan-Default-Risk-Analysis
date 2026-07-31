-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 04_Data_Cleaning.sql
-- Purpose     : Standardize raw banking data before analysis
-- Run After   : 03_Insert_Data.sql
-- =====================================================================

USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- 1. Standardize customer emails
--    Real-world CRM exports often contain stray whitespace and mixed
--    casing (see customer_id = 1). Trim and lower-case every email so
--    downstream joins/lookups are consistent.
-- ---------------------------------------------------------------------
UPDATE customers
SET email = LOWER(TRIM(email));

-- ---------------------------------------------------------------------
-- 2. Normalize employer names
--    Expand the abbreviation "Pvt. Ltd." to the full legal form
--    "Private Limited" for cleaner, report-ready employer names.
-- ---------------------------------------------------------------------
UPDATE employment_details
SET employer_name = REPLACE(employer_name, 'Pvt. Ltd.', 'Private Limited')
WHERE employer_name LIKE '%Pvt. Ltd.%';

-- ---------------------------------------------------------------------
-- 3. Apply a risk-based repricing adjustment
--    Bump the interest rate on already-defaulted, unsecured-leaning loan
--    products (Personal Loan = 2, Small Business Loan = 5) by 0.25%,
--    reflecting the higher risk premium a bank would charge in practice.
-- ---------------------------------------------------------------------
UPDATE loans
SET interest_rate = ROUND(interest_rate + 0.25, 2)
WHERE loan_status = 'Defaulted'
  AND loan_type_id IN (2, 5);

-- =====================================================================
-- Verification: confirm the cleaned tables look correct
-- =====================================================================
SELECT * FROM branches;
SELECT * FROM cities;
SELECT * FROM credit_scores;
SELECT * FROM customers;
SELECT * FROM employment_details;
SELECT * FROM loan_types;
SELECT * FROM loans;
SELECT * FROM payments;
