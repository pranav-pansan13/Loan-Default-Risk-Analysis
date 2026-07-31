-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 02_Create_Tables.sql
-- Purpose     : Define the relational schema (8 tables) and relationships
-- Run After   : 01_Database.sql
-- =====================================================================

USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- 1. cities  -- geographic lookup table
-- ---------------------------------------------------------------------
CREATE TABLE cities (
    city_id     INT AUTO_INCREMENT,
    city_name   VARCHAR(50) NOT NULL,
    state_name  VARCHAR(50) NOT NULL,
    region      VARCHAR(20) NOT NULL,
    PRIMARY KEY (city_id)
);

-- ---------------------------------------------------------------------
-- 2. branches  -- physical bank branches
-- ---------------------------------------------------------------------
CREATE TABLE branches (
    branch_id     INT AUTO_INCREMENT,
    branch_name   VARCHAR(80) NOT NULL,
    city_id       INT NOT NULL,
    manager_name  VARCHAR(80) NOT NULL,
    opening_date  DATE NOT NULL,
    PRIMARY KEY (branch_id)
);

-- ---------------------------------------------------------------------
-- 3. loan_types  -- product catalogue (secured / unsecured, rates, tenure)
-- ---------------------------------------------------------------------
CREATE TABLE loan_types (
    loan_type_id        INT AUTO_INCREMENT,
    loan_type_name      VARCHAR(50) NOT NULL,
    secured_flag        VARCHAR(3) NOT NULL,
    base_interest_rate  DECIMAL(5,2) NOT NULL,
    max_tenure_months   INT NOT NULL,
    PRIMARY KEY (loan_type_id)
);

-- ---------------------------------------------------------------------
-- 4. customers  -- borrower master data
-- ---------------------------------------------------------------------
CREATE TABLE customers (
    customer_id    INT AUTO_INCREMENT,
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    gender         VARCHAR(10) NOT NULL,
    date_of_birth  DATE NOT NULL,
    city_id        INT NOT NULL,
    phone          VARCHAR(15) NOT NULL,
    email          VARCHAR(100) NOT NULL,
    PRIMARY KEY (customer_id)
);

-- ---------------------------------------------------------------------
-- 5. employment_details  -- income and employment profile per customer
-- ---------------------------------------------------------------------
CREATE TABLE employment_details (
    employment_id          INT AUTO_INCREMENT,
    customer_id            INT NOT NULL,
    employment_type        VARCHAR(30) NOT NULL,
    employer_name          VARCHAR(80),
    monthly_income         DECIMAL(12,2) NOT NULL,
    years_in_current_job   DECIMAL(4,1) NOT NULL,
    PRIMARY KEY (employment_id)
);

-- ---------------------------------------------------------------------
-- 6. credit_scores  -- bureau score snapshot per customer
-- ---------------------------------------------------------------------
CREATE TABLE credit_scores (
    credit_score_id  INT AUTO_INCREMENT,
    customer_id      INT NOT NULL,
    score_value      INT NOT NULL,
    score_date       DATE NOT NULL,
    credit_band      VARCHAR(20) NOT NULL,
    PRIMARY KEY (credit_score_id)
);

-- ---------------------------------------------------------------------
-- 7. loans  -- core fact table: one row per disbursed loan
-- ---------------------------------------------------------------------
CREATE TABLE loans (
    loan_id        INT AUTO_INCREMENT,
    customer_id    INT NOT NULL,
    branch_id      INT NOT NULL,
    loan_type_id   INT NOT NULL,
    loan_amount    DECIMAL(12,2) NOT NULL,
    interest_rate  DECIMAL(5,2) NOT NULL,
    tenure_months  INT NOT NULL,
    start_date     DATE NOT NULL,
    loan_status    VARCHAR(20) NOT NULL,   -- Active | Closed | Defaulted
    default_date   DATE,                   -- NULL unless loan_status = 'Defaulted'
    PRIMARY KEY (loan_id)
);

-- ---------------------------------------------------------------------
-- 8. payments  -- repayment transaction history per loan
-- ---------------------------------------------------------------------
CREATE TABLE payments (
    payment_id      INT AUTO_INCREMENT,
    loan_id         INT NOT NULL,
    payment_date    DATE NOT NULL,
    due_amount      DECIMAL(12,2) NOT NULL,
    paid_amount     DECIMAL(12,2) NOT NULL,
    payment_status  VARCHAR(20) NOT NULL,  -- Paid | Partial | Missed
    days_late       INT NOT NULL,
    PRIMARY KEY (payment_id)
);

-- =====================================================================
-- Foreign Key Relationships
-- =====================================================================
ALTER TABLE branches
    ADD FOREIGN KEY (city_id) REFERENCES cities(city_id);

ALTER TABLE customers
    ADD FOREIGN KEY (city_id) REFERENCES cities(city_id);

ALTER TABLE employment_details
    ADD FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE credit_scores
    ADD FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE loans
    ADD FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE loans
    ADD FOREIGN KEY (branch_id) REFERENCES branches(branch_id);

ALTER TABLE loans
    ADD FOREIGN KEY (loan_type_id) REFERENCES loan_types(loan_type_id);

ALTER TABLE payments
    ADD FOREIGN KEY (loan_id) REFERENCES loans(loan_id);

-- =====================================================================
-- Verification
-- =====================================================================
SHOW TABLES;

DESC cities;
DESC branches;
DESC loan_types;
DESC customers;
DESC employment_details;
DESC credit_scores;
DESC loans;
DESC payments;
