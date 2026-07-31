-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 07_Transactions.sql
-- Purpose     : Demonstrate transaction control (COMMIT / ROLLBACK /
--               SAVEPOINT) and basic DDL commands on this schema
-- Run After   : 06_Views.sql
-- =====================================================================

USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- Demo 1: SAVEPOINT + ROLLBACK TO SAVEPOINT + COMMIT
-- Scenario: a teller updates a customer's phone number, sets a
-- savepoint, then attempts a second (incorrect) change. The bank rolls
-- back only to the savepoint -- undoing the bad change while keeping
-- the first, correct update -- and commits the final state.
-- ---------------------------------------------------------------------
START TRANSACTION;

UPDATE customers
SET phone = REPLACE(phone, ' ', '')
WHERE customer_id = 1;

SAVEPOINT customer_phone_checked;

UPDATE customers
SET phone = '0000000000'
WHERE customer_id = 1;

ROLLBACK TO SAVEPOINT customer_phone_checked;
COMMIT;

-- ---------------------------------------------------------------------
-- Demo 2: Full ROLLBACK
-- Scenario: a risk analyst simulates a repricing change on two loans
-- and a payment-status correction, decides the change was exploratory
-- only, and discards the entire transaction with ROLLBACK.
-- ---------------------------------------------------------------------
START TRANSACTION;

UPDATE loans
SET interest_rate = ROUND(interest_rate + 1.00, 2)
WHERE loan_id IN (3, 4);

SAVEPOINT temporary_rate_change;

UPDATE payments
SET payment_status = 'Missed'
WHERE loan_id = 1;

ROLLBACK;

-- =====================================================================
-- Bonus: DDL Command Practice (CREATE / TRUNCATE / DROP)
-- A disposable scratch table used purely to demonstrate DDL commands;
-- it is created, seeded, truncated, and dropped, leaving the core
-- schema untouched.
-- =====================================================================
CREATE TABLE ddl_practice_table (
    practice_id    INT AUTO_INCREMENT,
    practice_note  VARCHAR(100) NOT NULL,
    PRIMARY KEY (practice_id)
);

INSERT INTO ddl_practice_table (practice_note) VALUES
    ('This table exists only to demonstrate TRUNCATE and DROP TABLE.');

TRUNCATE TABLE ddl_practice_table;

DROP TABLE ddl_practice_table;
