-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 03_Insert_Data.sql
-- Purpose     : Seed all 8 tables with sample banking data
-- Run After   : 02_Create_Tables.sql
-- =====================================================================

USE loan_default_risk_analysis;

-- ---------------------------------------------------------------------
-- 1. cities  -- 10 rows covering major metro regions
-- ---------------------------------------------------------------------
INSERT INTO cities (city_name, state_name, region) VALUES
('Mumbai', 'Maharashtra', 'West'),
('Delhi', 'Delhi', 'North'),
('Bengaluru', 'Karnataka', 'South'),
('Chennai', 'Tamil Nadu', 'South'),
('Hyderabad', 'Telangana', 'South'),
('Pune', 'Maharashtra', 'West'),
('Kolkata', 'West Bengal', 'East'),
('Ahmedabad', 'Gujarat', 'West'),
('Jaipur', 'Rajasthan', 'North'),
('Lucknow', 'Uttar Pradesh', 'North');

-- ---------------------------------------------------------------------
-- 2. branches  -- 8 branches, each linked to a city
-- ---------------------------------------------------------------------
INSERT INTO branches (branch_name, city_id, manager_name, opening_date) VALUES
('Mumbai Central Branch', 1, 'Ramesh Kulkarni', '2008-04-10'),
('Delhi Connaught Branch', 2, 'Anita Sharma', '2006-09-18'),
('Bengaluru Tech Park Branch', 3, 'Sanjay Rao', '2012-01-25'),
('Chennai Mount Road Branch', 4, 'Lakshmi Subramanian', '2009-07-14'),
('Hyderabad Hitech Branch', 5, 'Naveen Reddy', '2014-03-22'),
('Pune Shivaji Nagar Branch', 6, 'Madhuri Deshpande', '2011-11-05'),
('Kolkata Park Street Branch', 7, 'Subhash Bose', '2010-05-30'),
('Ahmedabad CG Road Branch', 8, 'Paresh Shah', '2013-08-19');

-- ---------------------------------------------------------------------
-- 3. loan_types  -- 5 loan products (secured & unsecured)
-- ---------------------------------------------------------------------
INSERT INTO loan_types (loan_type_name, secured_flag, base_interest_rate, max_tenure_months) VALUES
('Home Loan', 'Yes', 8.50, 240),
('Personal Loan', 'No', 14.00, 60),
('Auto Loan', 'Yes', 10.25, 84),
('Education Loan', 'No', 11.75, 120),
('Small Business Loan', 'No', 13.25, 96);

-- ---------------------------------------------------------------------
-- 4. customers  -- 40 borrowers (note: row 1 has an intentionally
--    untrimmed / mixed-case email, cleaned later in 04_Data_Cleaning.sql)
-- ---------------------------------------------------------------------
INSERT INTO customers (first_name, last_name, gender, date_of_birth, city_id, phone, email) VALUES
('Aarav', 'Sharma', 'Male', '1994-03-15', 1, '9876500001', ' Aarav.Sharma@Example.com '),
('Priya', 'Nair', 'Female', '1988-07-21', 3, '9876500002', 'priya.nair@example.com'),
('Rohan', 'Mehta', 'Male', '1979-11-04', 8, '9876500003', 'rohan.mehta@example.com'),
('Neha', 'Verma', 'Female', '1999-01-12', 2, '9876500004', 'neha.verma@example.com'),
('Imran', 'Khan', 'Male', '1985-05-19', 5, '9876500005', 'imran.khan@example.com'),
('Kavya', 'Iyer', 'Female', '1992-09-30', 4, '9876500006', 'kavya.iyer@example.com'),
('Suresh', 'Patel', 'Male', '1972-12-08', 6, '9876500007', 'suresh.patel@example.com'),
('Ananya', 'Roy', 'Female', '1996-04-25', 7, '9876500008', 'ananya.roy@example.com'),
('Vikram', 'Singh', 'Male', '1980-08-13', 9, '9876500009', 'vikram.singh@example.com'),
('Meera', 'Joshi', 'Female', '1990-02-18', 1, '9876500010', 'meera.joshi@example.com'),
('Nikhil', 'Gupta', 'Male', '1997-06-09', 2, '9876500011', 'nikhil.gupta@example.com'),
('Farah', 'Ali', 'Female', '1983-10-22', 10, '9876500012', 'farah.ali@example.com'),
('Dev', 'Desai', 'Male', '1995-12-03', 8, '9876500013', 'dev.desai@example.com'),
('Sneha', 'Reddy', 'Female', '1991-03-27', 5, '9876500014', 'sneha.reddy@example.com'),
('Karan', 'Malhotra', 'Male', '1976-01-30', 2, '9876500015', 'karan.malhotra@example.com'),
('Pooja', 'Menon', 'Female', '1987-07-14', 6, '9876500016', 'pooja.menon@example.com'),
('Arjun', 'Rao', 'Male', '1998-11-11', 3, '9876500017', 'arjun.rao@example.com'),
('Ishita', 'Bose', 'Female', '1981-04-06', 7, '9876500018', 'ishita.bose@example.com'),
('Manish', 'Kumar', 'Male', '1974-09-01', 10, '9876500019', 'manish.kumar@example.com'),
('Tanvi', 'Shah', 'Female', '1993-05-05', 1, '9876500020', 'tanvi.shah@example.com'),
('Aditya', 'Jain', 'Male', '1989-12-17', 9, '9876500021', 'aditya.jain@example.com'),
('Ritu', 'Agarwal', 'Female', '1996-08-24', 8, '9876500022', 'ritu.agarwal@example.com'),
('Sameer', 'Qureshi', 'Male', '1984-02-09', 5, '9876500023', 'sameer.qureshi@example.com'),
('Lakshmi', 'Pillai', 'Female', '1978-06-16', 4, '9876500024', 'lakshmi.pillai@example.com'),
('Harsh', 'Vardhan', 'Male', '2000-10-28', 2, '9876500025', 'harsh.vardhan@example.com'),
('Divya', 'Kapoor', 'Female', '1994-01-03', 6, '9876500026', 'divya.kapoor@example.com'),
('Mohit', 'Bansal', 'Male', '1986-03-22', 1, '9876500027', 'mohit.bansal@example.com'),
('Asha', 'Thomas', 'Female', '1992-11-20', 3, '9876500028', 'asha.thomas@example.com'),
('Gaurav', 'Sinha', 'Male', '1977-04-02', 7, '9876500029', 'gaurav.sinha@example.com'),
('Nisha', 'Chauhan', 'Female', '1985-09-09', 10, '9876500030', 'nisha.chauhan@example.com'),
('Pranav', 'Kulkarni', 'Male', '1991-06-01', 6, '9876500031', 'pranav.kulkarni@example.com'),
('Sana', 'Sheikh', 'Female', '1998-12-19', 5, '9876500032', 'sana.sheikh@example.com'),
('Yash', 'Trivedi', 'Male', '1982-08-31', 8, '9876500033', 'yash.trivedi@example.com'),
('Komal', 'Bhatia', 'Female', '1999-07-07', 9, '9876500034', 'komal.bhatia@example.com'),
('Rahul', 'Das', 'Male', '1975-02-26', 7, '9876500035', 'rahul.das@example.com'),
('Shruti', 'Narang', 'Female', '1988-10-11', 2, '9876500036', 'shruti.narang@example.com'),
('Varun', 'Nambiar', 'Male', '1993-03-17', 4, '9876500037', 'varun.nambiar@example.com'),
('Geeta', 'Mishra', 'Female', '1980-05-23', 10, '9876500038', 'geeta.mishra@example.com'),
('Omkar', 'Sawant', 'Male', '1997-01-29', 1, '9876500039', 'omkar.sawant@example.com'),
('Tara', 'Lal', 'Female', '1995-09-15', 3, '9876500040', 'tara.lal@example.com');

-- ---------------------------------------------------------------------
-- 5. employment_details  -- income & employment profile per customer
-- ---------------------------------------------------------------------
INSERT INTO employment_details (customer_id, employment_type, employer_name, monthly_income, years_in_current_job) VALUES
(1, 'Salaried', 'Infosys Pvt. Ltd.', 76000.00, 4.5),
(2, 'Salaried', 'Accenture Pvt. Ltd.', 92000.00, 6.0),
(3, 'Self-employed', 'Mehta Textiles', 125000.00, 11.0),
(4, 'Contract', 'Retail Desk Services', 28000.00, 1.2),
(5, 'Self-employed', 'Khan Traders', 68000.00, 7.5),
(6, 'Salaried', 'TCS Pvt. Ltd.', 84000.00, 5.0),
(7, 'Retired', NULL, 45000.00, 0.0),
(8, 'Contract', 'MediaWorks Studio', 36000.00, 2.0),
(9, 'Salaried', 'Rajasthan Motors', 72000.00, 8.0),
(10, 'Salaried', 'HDFC Life', 88000.00, 5.0),
(11, 'Student', NULL, 18000.00, 0.5),
(12, 'Salaried', 'City Hospital', 65000.00, 7.0),
(13, 'Self-employed', 'Desai Electronics', 54000.00, 4.0),
(14, 'Salaried', 'PharmaCore Pvt. Ltd.', 97000.00, 6.0),
(15, 'Self-employed', 'Malhotra Foods', 150000.00, 14.0),
(16, 'Salaried', 'Finserve Pvt. Ltd.', 78000.00, 4.0),
(17, 'Contract', 'AppCraft Labs', 42000.00, 1.5),
(18, 'Salaried', 'Eastern Retail', 70000.00, 9.0),
(19, 'Retired', NULL, 52000.00, 0.0),
(20, 'Salaried', 'ICICI Securities', 104000.00, 7.0),
(21, 'Self-employed', 'Jain Furniture', 61000.00, 6.0),
(22, 'Contract', 'Garment Hub', 32000.00, 1.0),
(23, 'Self-employed', 'Qureshi Auto Works', 73000.00, 8.0),
(24, 'Salaried', 'Chennai Port Trust', 83000.00, 12.0),
(25, 'Student', NULL, 16000.00, 0.2),
(26, 'Salaried', 'Bajaj Finance', 69000.00, 3.0),
(27, 'Self-employed', 'Sawant Logistics', 115000.00, 10.0),
(28, 'Salaried', 'Wipro Pvt. Ltd.', 90000.00, 5.5),
(29, 'Self-employed', 'Sinha Printing', 48000.00, 5.0),
(30, 'Contract', 'CallCare Services', 30000.00, 1.8),
(31, 'Salaried', 'Persistent Systems', 98000.00, 6.0),
(32, 'Student', NULL, 22000.00, 0.4),
(33, 'Self-employed', 'Trivedi Packaging', 82000.00, 7.0),
(34, 'Contract', 'EventKart', 26000.00, 0.8),
(35, 'Retired', NULL, 39000.00, 0.0),
(36, 'Salaried', 'Delhi Metro', 87000.00, 9.0),
(37, 'Salaried', 'Hyundai Motors', 74000.00, 5.0),
(38, 'Salaried', 'Lucknow University', 76000.00, 13.0),
(39, 'Contract', 'QuickDelivery', 34000.00, 1.1),
(40, 'Salaried', 'IBM Pvt. Ltd.', 95000.00, 4.8);

-- ---------------------------------------------------------------------
-- 6. credit_scores  -- bureau score snapshot per customer
-- ---------------------------------------------------------------------
INSERT INTO credit_scores (customer_id, score_value, score_date, credit_band) VALUES
(1, 735, '2025-01-05', 'Good'),
(2, 780, '2025-01-06', 'Very Good'),
(3, 690, '2025-01-07', 'Fair'),
(4, 612, '2025-01-08', 'Poor'),
(5, 665, '2025-01-09', 'Fair'),
(6, 748, '2025-01-10', 'Good'),
(7, 710, '2025-01-11', 'Good'),
(8, 640, '2025-01-12', 'Poor'),
(9, 700, '2025-01-13', 'Good'),
(10, 795, '2025-01-14', 'Very Good'),
(11, 608, '2025-01-15', 'Poor'),
(12, 672, '2025-01-16', 'Fair'),
(13, 630, '2025-01-17', 'Poor'),
(14, 802, '2025-01-18', 'Excellent'),
(15, 720, '2025-01-19', 'Good'),
(16, 758, '2025-01-20', 'Very Good'),
(17, 650, '2025-01-21', 'Fair'),
(18, 705, '2025-01-22', 'Good'),
(19, 625, '2025-01-23', 'Poor'),
(20, 815, '2025-01-24', 'Excellent'),
(21, 668, '2025-01-25', 'Fair'),
(22, 645, '2025-01-26', 'Poor'),
(23, 682, '2025-01-27', 'Fair'),
(24, 735, '2025-01-28', 'Good'),
(25, 590, '2025-01-29', 'Poor'),
(26, 722, '2025-01-30', 'Good'),
(27, 760, '2025-01-31', 'Very Good'),
(28, 798, '2025-02-01', 'Very Good'),
(29, 615, '2025-02-02', 'Poor'),
(30, 655, '2025-02-03', 'Fair'),
(31, 785, '2025-02-04', 'Very Good'),
(32, 602, '2025-02-05', 'Poor'),
(33, 695, '2025-02-06', 'Fair'),
(34, 610, '2025-02-07', 'Poor'),
(35, 675, '2025-02-08', 'Fair'),
(36, 742, '2025-02-09', 'Good'),
(37, 728, '2025-02-10', 'Good'),
(38, 755, '2025-02-11', 'Very Good'),
(39, 620, '2025-02-12', 'Poor'),
(40, 805, '2025-02-13', 'Excellent');

-- ---------------------------------------------------------------------
-- 7. loans  -- 50 loans across customers, branches & loan types
-- ---------------------------------------------------------------------
INSERT INTO loans (customer_id, branch_id, loan_type_id, loan_amount, interest_rate, tenure_months, start_date, loan_status, default_date) VALUES
(1, 1, 1, 3500000.00, 8.70, 180, '2024-01-10', 'Active', NULL),
(2, 3, 3, 900000.00, 10.40, 60, '2023-03-12', 'Closed', NULL),
(3, 8, 5, 1800000.00, 13.75, 72, '2024-05-16', 'Defaulted', '2025-09-15'),
(4, 2, 2, 250000.00, 15.25, 36, '2024-02-19', 'Defaulted', '2025-01-20'),
(5, 5, 5, 1200000.00, 13.50, 60, '2024-06-01', 'Active', NULL),
(6, 4, 4, 650000.00, 12.00, 84, '2023-08-05', 'Active', NULL),
(7, 6, 1, 2200000.00, 8.90, 180, '2022-11-15', 'Active', NULL),
(8, 7, 2, 300000.00, 15.00, 36, '2024-04-18', 'Defaulted', '2025-02-18'),
(9, 8, 3, 750000.00, 10.75, 48, '2024-01-15', 'Active', NULL),
(10, 1, 1, 4800000.00, 8.60, 180, '2021-07-20', 'Closed', NULL),
(11, 2, 4, 500000.00, 12.25, 84, '2023-10-02', 'Defaulted', '2025-04-12'),
(12, 2, 2, 400000.00, 14.50, 48, '2023-05-14', 'Active', NULL),
(13, 8, 5, 850000.00, 14.10, 60, '2024-03-08', 'Defaulted', '2025-03-10'),
(14, 5, 1, 3000000.00, 8.80, 180, '2023-12-01', 'Active', NULL),
(15, 2, 5, 2500000.00, 13.40, 72, '2021-11-09', 'Closed', NULL),
(16, 6, 3, 850000.00, 10.50, 60, '2024-07-03', 'Active', NULL),
(17, 3, 2, 450000.00, 15.10, 48, '2024-02-12', 'Defaulted', '2025-05-22'),
(18, 7, 1, 2700000.00, 8.75, 180, '2022-08-18', 'Active', NULL),
(19, 2, 2, 350000.00, 15.50, 36, '2024-03-23', 'Defaulted', '2025-05-10'),
(20, 1, 1, 5200000.00, 8.65, 180, '2023-02-01', 'Active', NULL),
(21, 8, 5, 950000.00, 13.95, 60, '2023-12-20', 'Defaulted', '2025-06-05'),
(22, 8, 2, 280000.00, 15.20, 36, '2024-05-25', 'Defaulted', '2025-03-24'),
(23, 5, 3, 700000.00, 10.60, 48, '2024-06-15', 'Active', NULL),
(24, 4, 1, 2400000.00, 8.70, 180, '2021-04-03', 'Closed', NULL),
(25, 2, 4, 550000.00, 12.50, 84, '2023-09-01', 'Defaulted', '2025-07-01'),
(26, 6, 2, 380000.00, 14.40, 36, '2024-02-01', 'Active', NULL),
(27, 1, 5, 1700000.00, 13.35, 72, '2023-10-10', 'Active', NULL),
(28, 3, 1, 3300000.00, 8.55, 180, '2022-03-12', 'Closed', NULL),
(29, 7, 2, 260000.00, 15.40, 36, '2024-04-27', 'Defaulted', '2025-08-08'),
(30, 2, 2, 320000.00, 15.05, 36, '2024-01-26', 'Defaulted', '2025-06-18'),
(31, 6, 3, 950000.00, 10.35, 60, '2024-08-01', 'Active', NULL),
(32, 5, 4, 600000.00, 12.65, 84, '2024-06-01', 'Defaulted', '2025-09-03'),
(33, 8, 5, 1400000.00, 13.60, 72, '2024-02-10', 'Active', NULL),
(34, 8, 2, 220000.00, 15.35, 36, '2024-05-16', 'Defaulted', '2025-07-14'),
(35, 7, 1, 1800000.00, 8.95, 180, '2023-01-05', 'Active', NULL),
(36, 2, 3, 650000.00, 10.55, 48, '2024-03-09', 'Active', NULL),
(37, 4, 2, 420000.00, 14.75, 48, '2024-07-12', 'Active', NULL),
(38, 2, 4, 700000.00, 11.90, 84, '2023-08-21', 'Active', NULL),
(39, 1, 2, 240000.00, 15.45, 36, '2024-04-08', 'Defaulted', '2025-08-28'),
(40, 3, 1, 4100000.00, 8.50, 180, '2023-11-02', 'Active', NULL),
(1, 1, 2, 300000.00, 14.30, 36, '2024-08-15', 'Active', NULL),
(5, 5, 3, 800000.00, 10.45, 48, '2023-05-01', 'Closed', NULL),
(10, 1, 2, 500000.00, 14.10, 36, '2022-09-12', 'Closed', NULL),
(13, 8, 2, 200000.00, 15.60, 36, '2024-07-19', 'Defaulted', '2025-10-02'),
(15, 2, 1, 6000000.00, 8.70, 180, '2024-01-12', 'Active', NULL),
(20, 1, 3, 1100000.00, 10.25, 60, '2024-06-10', 'Active', NULL),
(23, 5, 5, 1000000.00, 14.00, 60, '2024-02-14', 'Defaulted', '2025-11-11'),
(27, 1, 1, 4500000.00, 8.55, 180, '2023-07-23', 'Active', NULL),
(31, 6, 2, 350000.00, 14.25, 36, '2024-09-02', 'Active', NULL),
(33, 8, 2, 280000.00, 14.35, 36, '2024-08-05', 'Active', NULL);

-- ---------------------------------------------------------------------
-- 8. payments  -- 80 repayment transactions across all loans
-- ---------------------------------------------------------------------
INSERT INTO payments (loan_id, payment_date, due_amount, paid_amount, payment_status, days_late) VALUES
(1, '2024-02-05', 35000.00, 35000.00, 'Paid', 0),
(2, '2023-04-10', 18000.00, 18000.00, 'Paid', 0),
(3, '2024-06-15', 42000.00, 15000.00, 'Partial', 35),
(4, '2024-03-20', 15000.00, 0.00, 'Missed', 60),
(5, '2024-07-05', 30000.00, 30000.00, 'Paid', 0),
(6, '2023-09-10', 9000.00, 9000.00, 'Paid', 0),
(7, '2022-12-05', 24000.00, 24000.00, 'Paid', 0),
(8, '2024-05-18', 14000.00, 0.00, 'Missed', 45),
(9, '2024-02-12', 16000.00, 16000.00, 'Paid', 0),
(10, '2021-08-08', 52000.00, 52000.00, 'Paid', 0),
(11, '2023-11-15', 8000.00, 0.00, 'Missed', 75),
(12, '2023-06-09', 16000.00, 16000.00, 'Paid', 0),
(13, '2024-04-15', 24000.00, 10000.00, 'Partial', 40),
(14, '2024-01-05', 32000.00, 32000.00, 'Paid', 0),
(15, '2021-12-11', 48000.00, 48000.00, 'Paid', 0),
(16, '2024-08-08', 17000.00, 17000.00, 'Paid', 0),
(17, '2024-03-17', 18000.00, 5000.00, 'Partial', 25),
(18, '2022-09-12', 29000.00, 29000.00, 'Paid', 0),
(19, '2024-04-22', 15000.00, 0.00, 'Missed', 80),
(20, '2023-03-10', 56000.00, 56000.00, 'Paid', 0),
(21, '2024-01-19', 25000.00, 9000.00, 'Partial', 50),
(22, '2024-06-24', 13000.00, 0.00, 'Missed', 65),
(23, '2024-07-15', 15000.00, 15000.00, 'Paid', 0),
(24, '2021-05-06', 26000.00, 26000.00, 'Paid', 0),
(25, '2023-10-10', 8500.00, 0.00, 'Missed', 90),
(26, '2024-03-03', 15000.00, 15000.00, 'Paid', 0),
(27, '2023-11-09', 36000.00, 36000.00, 'Paid', 0),
(28, '2022-04-15', 34000.00, 34000.00, 'Paid', 0),
(29, '2024-05-28', 12000.00, 0.00, 'Missed', 70),
(30, '2024-02-25', 14500.00, 2000.00, 'Partial', 55),
(31, '2024-09-05', 19000.00, 19000.00, 'Paid', 0),
(32, '2024-07-01', 9000.00, 0.00, 'Missed', 45),
(33, '2024-03-07', 29000.00, 29000.00, 'Paid', 0),
(34, '2024-06-18', 11000.00, 0.00, 'Missed', 85),
(35, '2023-02-10', 21000.00, 21000.00, 'Paid', 0),
(36, '2024-04-08', 14000.00, 14000.00, 'Paid', 0),
(37, '2024-08-13', 17000.00, 17000.00, 'Paid', 0),
(38, '2023-09-20', 9500.00, 9500.00, 'Paid', 0),
(39, '2024-05-09', 12000.00, 0.00, 'Missed', 78),
(40, '2023-12-01', 43000.00, 43000.00, 'Paid', 0),
(41, '2024-09-14', 12000.00, 12000.00, 'Paid', 0),
(42, '2023-06-04', 17000.00, 17000.00, 'Paid', 0),
(43, '2022-10-11', 18000.00, 18000.00, 'Paid', 0),
(44, '2024-08-21', 9500.00, 0.00, 'Missed', 62),
(45, '2024-02-16', 61000.00, 61000.00, 'Paid', 0),
(46, '2024-07-11', 21000.00, 21000.00, 'Paid', 0),
(47, '2024-03-18', 26000.00, 8000.00, 'Partial', 48),
(48, '2023-08-22', 47000.00, 47000.00, 'Paid', 0),
(49, '2024-10-03', 14000.00, 14000.00, 'Paid', 0),
(50, '2024-09-07', 12500.00, 12500.00, 'Paid', 0),
(1, '2024-03-05', 35000.00, 35000.00, 'Paid', 0),
(3, '2024-07-15', 42000.00, 0.00, 'Missed', 70),
(3, '2024-08-15', 42000.00, 0.00, 'Missed', 100),
(4, '2024-04-20', 15000.00, 0.00, 'Missed', 90),
(5, '2024-08-05', 30000.00, 30000.00, 'Paid', 0),
(8, '2024-06-18', 14000.00, 0.00, 'Missed', 75),
(8, '2024-07-18', 14000.00, 5000.00, 'Partial', 95),
(10, '2021-09-08', 52000.00, 52000.00, 'Paid', 0),
(11, '2023-12-15', 8000.00, 0.00, 'Missed', 105),
(13, '2024-05-15', 24000.00, 0.00, 'Missed', 70),
(13, '2024-06-15', 24000.00, 6000.00, 'Partial', 95),
(14, '2024-02-05', 32000.00, 32000.00, 'Paid', 0),
(15, '2022-01-11', 48000.00, 48000.00, 'Paid', 0),
(17, '2024-04-17', 18000.00, 0.00, 'Missed', 55),
(19, '2024-05-22', 15000.00, 0.00, 'Missed', 110),
(20, '2023-04-10', 56000.00, 56000.00, 'Paid', 0),
(21, '2024-02-19', 25000.00, 0.00, 'Missed', 80),
(22, '2024-07-24', 13000.00, 0.00, 'Missed', 96),
(24, '2021-06-06', 26000.00, 26000.00, 'Paid', 0),
(25, '2023-11-10', 8500.00, 0.00, 'Missed', 120),
(27, '2023-12-09', 36000.00, 36000.00, 'Paid', 0),
(28, '2022-05-15', 34000.00, 34000.00, 'Paid', 0),
(29, '2024-06-28', 12000.00, 0.00, 'Missed', 100),
(30, '2024-03-25', 14500.00, 0.00, 'Missed', 85),
(32, '2024-08-01', 9000.00, 0.00, 'Missed', 75),
(34, '2024-07-18', 11000.00, 0.00, 'Missed', 115),
(39, '2024-06-09', 12000.00, 0.00, 'Missed', 108),
(44, '2024-09-21', 9500.00, 0.00, 'Missed', 92),
(47, '2024-04-18', 26000.00, 0.00, 'Missed', 82),
(48, '2023-09-22', 47000.00, 47000.00, 'Paid', 0);

-- =====================================================================
-- Quick row-count sanity check
-- =====================================================================
SELECT 'cities' AS table_name, COUNT(*) AS row_count FROM cities
UNION ALL
SELECT 'branches' AS table_name, COUNT(*) AS row_count FROM branches
UNION ALL
SELECT 'loan_types' AS table_name, COUNT(*) AS row_count FROM loan_types
UNION ALL
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'employment_details' AS table_name, COUNT(*) AS row_count FROM employment_details
UNION ALL
SELECT 'credit_scores' AS table_name, COUNT(*) AS row_count FROM credit_scores
UNION ALL
SELECT 'loans' AS table_name, COUNT(*) AS row_count FROM loans
UNION ALL
SELECT 'payments' AS table_name, COUNT(*) AS row_count FROM payments;
