-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 01_Database.sql
-- Purpose     : Create and select the working database
-- Author      : Pranav Pansande
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Create the database that will hold every table for this project
-- ---------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- 2. Switch context to the new database
-- ---------------------------------------------------------------------
USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- 3. Confirm the database was created successfully
-- ---------------------------------------------------------------------
SHOW DATABASES;
