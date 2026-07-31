-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 06_Views.sql
-- Purpose     : Reusable views that power the business queries and
--               simplify reporting for downstream BI tools
-- Run After   : 04_Data_Cleaning.sql
-- Note        : vw_branch_default_rate is required by Q23 and Q26 in
--               05_Business_Queries.sql, so run this file before them.
-- =====================================================================

USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- View 1: vw_loan_customer_profile
-- A flattened, one-row-per-loan view joining every dimension table.
-- This is the single view an analyst or BI tool needs for most
-- customer/loan-level reporting.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_loan_customer_profile AS
SELECT
    l.loan_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ci.city_name,
    b.branch_name,
    lt.loan_type_name,
    ed.employment_type,
    ed.monthly_income,
    cs.score_value,
    cs.credit_band,
    l.loan_amount,
    l.interest_rate,
    l.tenure_months,
    l.loan_status,
    l.default_date
FROM loans l
INNER JOIN customers          c  ON l.customer_id   = c.customer_id
INNER JOIN cities             ci ON c.city_id       = ci.city_id
INNER JOIN branches           b  ON l.branch_id     = b.branch_id
INNER JOIN loan_types         lt ON l.loan_type_id  = lt.loan_type_id
INNER JOIN employment_details ed ON c.customer_id   = ed.customer_id
INNER JOIN credit_scores      cs ON c.customer_id   = cs.customer_id;

-- Verify
SELECT * FROM vw_loan_customer_profile
ORDER BY loan_id
LIMIT 10;

-- ---------------------------------------------------------------------
-- View 2: vw_branch_default_rate
-- Branch-level scorecard: total loans, defaulted loans, and the
-- resulting default percentage. Powers the branch ranking queries
-- (Q23, Q26) and any branch-performance dashboard.
-- ---------------------------------------------------------------------
CREATE OR REPLACE VIEW vw_branch_default_rate AS
SELECT
    b.branch_id,
    b.branch_name,
    COUNT(l.loan_id)  AS total_loans,
    COUNT(d.loan_id)  AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_percentage
FROM branches b
LEFT JOIN loans l ON b.branch_id = l.branch_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY b.branch_id, b.branch_name;

-- Verify
SELECT * FROM vw_branch_default_rate
ORDER BY default_percentage DESC;
