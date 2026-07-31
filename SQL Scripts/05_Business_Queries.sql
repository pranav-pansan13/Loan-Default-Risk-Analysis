-- =====================================================================
-- Loan Default Risk Analysis using SQL
-- File        : 05_Business_Queries.sql
-- Purpose     : 40 banking-analyst business questions answered in SQL
-- Run After   : 06_Views.sql  (Q23 and Q26 depend on vw_branch_default_rate)
-- =====================================================================

USE loan_default_risk_analysis;

-- =====================================================================
-- SECTION A | Portfolio Overview & Aggregations              (Q01-Q10)
-- =====================================================================

-- Q01. How many loans exist in each loan status?
SELECT
    loan_status,
    COUNT(*) AS number_of_loans
FROM loans
GROUP BY loan_status
ORDER BY number_of_loans DESC;

-- Q02. What percentage of all loans have defaulted?
SELECT
    COUNT(*) AS total_loans,
    (SELECT COUNT(*) FROM loans WHERE loan_status = 'Defaulted') AS defaulted_loans,
    ROUND((SELECT COUNT(*) FROM loans WHERE loan_status = 'Defaulted') * 100 / COUNT(*), 2) AS default_percentage
FROM loans;

-- Q03. What is the total, average, smallest, and largest loan amount by loan type?
SELECT
    lt.loan_type_name,
    COUNT(l.loan_id) AS total_loans,
    SUM(l.loan_amount) AS total_loan_amount,
    ROUND(AVG(l.loan_amount), 2) AS average_loan_amount,
    MIN(l.loan_amount) AS smallest_loan,
    MAX(l.loan_amount) AS largest_loan
FROM loan_types lt
INNER JOIN loans l ON lt.loan_type_id = l.loan_type_id
GROUP BY lt.loan_type_id, lt.loan_type_name
ORDER BY total_loan_amount DESC;

-- Q04. Which loan types have the highest default rate?
SELECT
    lt.loan_type_name,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM loan_types lt
INNER JOIN loans l ON lt.loan_type_id = l.loan_type_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY lt.loan_type_id, lt.loan_type_name
ORDER BY default_rate DESC;

-- Q05. Which customers currently have defaulted loans?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    l.loan_id,
    lt.loan_type_name,
    l.loan_amount,
    l.default_date
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
INNER JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
WHERE l.loan_status = 'Defaulted'
ORDER BY l.default_date
LIMIT 15;

-- Q06. Which large active loans or defaulted loans require management attention?
SELECT
    loan_id,
    customer_id,
    loan_amount,
    loan_status,
    interest_rate
FROM loans
WHERE loan_amount BETWEEN 1000000 AND 6000000
AND (loan_status = 'Active' OR loan_status = 'Defaulted')
ORDER BY loan_amount DESC;

-- Q07. Which non-salaried customers have unsecured loan products?
SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ed.employment_type,
    lt.loan_type_name,
    l.loan_amount,
    l.loan_status
FROM customers c
INNER JOIN employment_details ed ON c.customer_id = ed.customer_id
INNER JOIN loans l ON c.customer_id = l.customer_id
INNER JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
WHERE NOT ed.employment_type = 'Salaried'
AND lt.secured_flag IN ('No')
ORDER BY ed.employment_type, l.loan_amount DESC;

-- Q08. How can customer names and email fields be standardized for reporting?
SELECT
    customer_id,
    CONCAT(UPPER(TRIM(first_name)), ' ', UPPER(TRIM(last_name))) AS customer_name_upper,
    LOWER(TRIM(email)) AS clean_email,
    REPLACE(LOWER(TRIM(email)), '@example.com', '@bankmail.com') AS bank_email_format,
    LENGTH(TRIM(phone)) AS phone_length,
    LEFT(TRIM(phone), 3) AS phone_prefix,
    RIGHT(LOWER(TRIM(email)), 12) AS email_domain_sample,
    MID(LOWER(TRIM(email)), 1, 5) AS email_start
FROM customers
WHERE email LIKE '%example.com%'
ORDER BY customer_id
LIMIT 10 OFFSET 5;

-- Q09. Which loans have no default date recorded?
SELECT
    loan_id,
    customer_id,
    loan_amount,
    loan_status,
    default_date
FROM loans
WHERE default_date IS NULL
ORDER BY loan_amount DESC;

-- Q10. What distinct employment types exist in the borrower base?
SELECT DISTINCT
    employment_type
FROM employment_details
ORDER BY employment_type;


-- =====================================================================
-- SECTION B | Segmentation & Risk Drivers                    (Q11-Q20)
-- =====================================================================

-- Q11. Which age group has the highest loan default rate?
SELECT
    age_group,
    total_loans,
    defaulted_loans,
    ROUND(defaulted_loans * 100 / total_loans, 2) AS default_rate
FROM (
    SELECT
        '18-30' AS age_group,
        COUNT(l.loan_id) AS total_loans,
        (SELECT COUNT(l2.loan_id)
         FROM loans l2
         INNER JOIN customers c2 ON l2.customer_id = c2.customer_id
         WHERE l2.loan_status = 'Defaulted'
         AND YEAR(CURDATE()) - YEAR(c2.date_of_birth) BETWEEN 18 AND 30) AS defaulted_loans
    FROM loans l
    INNER JOIN customers c ON l.customer_id = c.customer_id
    WHERE YEAR(CURDATE()) - YEAR(c.date_of_birth) BETWEEN 18 AND 30
    UNION ALL
    SELECT
        '31-40' AS age_group,
        COUNT(l.loan_id) AS total_loans,
        (SELECT COUNT(l2.loan_id)
         FROM loans l2
         INNER JOIN customers c2 ON l2.customer_id = c2.customer_id
         WHERE l2.loan_status = 'Defaulted'
         AND YEAR(CURDATE()) - YEAR(c2.date_of_birth) BETWEEN 31 AND 40) AS defaulted_loans
    FROM loans l
    INNER JOIN customers c ON l.customer_id = c.customer_id
    WHERE YEAR(CURDATE()) - YEAR(c.date_of_birth) BETWEEN 31 AND 40
    UNION ALL
    SELECT
        '41-50' AS age_group,
        COUNT(l.loan_id) AS total_loans,
        (SELECT COUNT(l2.loan_id)
         FROM loans l2
         INNER JOIN customers c2 ON l2.customer_id = c2.customer_id
         WHERE l2.loan_status = 'Defaulted'
         AND YEAR(CURDATE()) - YEAR(c2.date_of_birth) BETWEEN 41 AND 50) AS defaulted_loans
    FROM loans l
    INNER JOIN customers c ON l.customer_id = c.customer_id
    WHERE YEAR(CURDATE()) - YEAR(c.date_of_birth) BETWEEN 41 AND 50
    UNION ALL
    SELECT
        '51+' AS age_group,
        COUNT(l.loan_id) AS total_loans,
        (SELECT COUNT(l2.loan_id)
         FROM loans l2
         INNER JOIN customers c2 ON l2.customer_id = c2.customer_id
         WHERE l2.loan_status = 'Defaulted'
         AND YEAR(CURDATE()) - YEAR(c2.date_of_birth) >= 51) AS defaulted_loans
    FROM loans l
    INNER JOIN customers c ON l.customer_id = c.customer_id
    WHERE YEAR(CURDATE()) - YEAR(c.date_of_birth) >= 51
) age_data
ORDER BY default_rate DESC;

-- Q12. Which income groups are most likely to default?
SELECT
    income_group,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM (
    SELECT customer_id, 'Below 40000' AS income_group
    FROM employment_details
    WHERE monthly_income < 40000
    UNION ALL
    SELECT customer_id, '40000-69999' AS income_group
    FROM employment_details
    WHERE monthly_income BETWEEN 40000 AND 69999
    UNION ALL
    SELECT customer_id, '70000-99999' AS income_group
    FROM employment_details
    WHERE monthly_income BETWEEN 70000 AND 99999
    UNION ALL
    SELECT customer_id, '100000 and above' AS income_group
    FROM employment_details
    WHERE monthly_income >= 100000
) income_data
INNER JOIN loans l ON income_data.customer_id = l.customer_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY income_group
ORDER BY default_rate DESC;

-- Q13. Which employment types show higher default rates?
SELECT
    ed.employment_type,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM employment_details ed
INNER JOIN loans l ON ed.customer_id = l.customer_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY ed.employment_type
ORDER BY default_rate DESC;

-- Q14. Which cities have the highest number of defaults?
SELECT
    ci.city_name,
    ci.region,
    COUNT(l.loan_id) AS defaulted_loans,
    SUM(l.loan_amount) AS defaulted_loan_amount
FROM cities ci
INNER JOIN customers c ON ci.city_id = c.city_id
INNER JOIN loans l ON c.customer_id = l.customer_id
WHERE l.loan_status = 'Defaulted'
GROUP BY ci.city_id, ci.city_name, ci.region
ORDER BY defaulted_loans DESC, defaulted_loan_amount DESC;

-- Q15. Which branches have the highest default percentage?
SELECT
    b.branch_name,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_percentage
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY b.branch_id, b.branch_name
ORDER BY default_percentage DESC;

-- Q16. Does loan amount band affect default probability?
SELECT
    FLOOR(l.loan_amount / 500000) * 500000 AS amount_band_start,
    CEIL(l.loan_amount / 500000) * 500000 AS amount_band_end,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM loans l
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY amount_band_start, amount_band_end
ORDER BY amount_band_start;

-- Q17. How does loan tenure affect default rate?
SELECT
    tenure_group,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM (
    SELECT loan_id, 'Up to 36 months' AS tenure_group
    FROM loans
    WHERE tenure_months <= 36
    UNION ALL
    SELECT loan_id, '37-60 months' AS tenure_group
    FROM loans
    WHERE tenure_months BETWEEN 37 AND 60
    UNION ALL
    SELECT loan_id, '61-120 months' AS tenure_group
    FROM loans
    WHERE tenure_months BETWEEN 61 AND 120
    UNION ALL
    SELECT loan_id, 'Above 120 months' AS tenure_group
    FROM loans
    WHERE tenure_months > 120
) tenure_data
INNER JOIN loans l ON tenure_data.loan_id = l.loan_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY tenure_group
ORDER BY default_rate DESC;

-- Q18. Which customers have missed or partially paid multiple payments?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    l.loan_id,
    COUNT(p.payment_id) AS problem_payments,
    MAX(p.days_late) AS highest_days_late
FROM customers c
INNER JOIN loans l ON c.customer_id = l.customer_id
INNER JOIN payments p ON l.loan_id = p.loan_id
WHERE p.payment_status IN ('Missed', 'Partial')
GROUP BY c.customer_id, customer_name, l.loan_id
HAVING COUNT(p.payment_id) >= 2
ORDER BY problem_payments DESC, highest_days_late DESC;

-- Q19. Which loan categories generate the highest estimated loss?
SELECT
    lt.loan_type_name,
    SUM(l.loan_amount) AS defaulted_principal,
    SUM(paid.total_paid) AS amount_collected,
    SUM(l.loan_amount) - SUM(paid.total_paid) AS estimated_loss
FROM loan_types lt
INNER JOIN loans l ON lt.loan_type_id = l.loan_type_id
INNER JOIN (
    SELECT
        loan_id,
        SUM(paid_amount) AS total_paid
    FROM payments
    GROUP BY loan_id
) paid ON l.loan_id = paid.loan_id
WHERE l.loan_status = 'Defaulted'
GROUP BY lt.loan_type_id, lt.loan_type_name
ORDER BY estimated_loss DESC;

-- Q20. Which customer segments look safest to lend to?
SELECT
    ed.employment_type,
    cs.credit_band,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM employment_details ed
INNER JOIN credit_scores cs ON ed.customer_id = cs.customer_id
INNER JOIN loans l ON ed.customer_id = l.customer_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY ed.employment_type, cs.credit_band
HAVING COUNT(l.loan_id) >= 2
AND COUNT(d.loan_id) = 0
ORDER BY total_loans DESC;


-- =====================================================================
-- SECTION C | Time Intelligence & Aggregated Views           (Q21-Q26)
-- =====================================================================

-- Q21. Which month records the highest number of defaults?
SELECT
    YEAR(default_date) AS default_year,
    MONTH(default_date) AS default_month_number,
    MONTHNAME(default_date) AS default_month_name,
    DATE_FORMAT(default_date, '%M %Y') AS default_month_label,
    COUNT(*) AS default_count,
    SUM(loan_amount) AS defaulted_amount
FROM loans
WHERE loan_status = 'Defaulted'
AND default_date IS NOT NULL
GROUP BY
    YEAR(default_date),
    MONTH(default_date),
    MONTHNAME(default_date),
    DATE_FORMAT(default_date, '%M %Y')
ORDER BY default_count DESC, defaulted_amount DESC;

-- Q22. What is the average outstanding amount by loan type?
SELECT
    lt.loan_type_name,
    ROUND(AVG(balance_data.outstanding_amount), 2) AS average_outstanding_amount
FROM loan_types lt
INNER JOIN (
    SELECT
        l.loan_id,
        l.loan_type_id,
        l.loan_amount - SUM(p.paid_amount) AS outstanding_amount
    FROM loans l
    INNER JOIN payments p ON l.loan_id = p.loan_id
    GROUP BY l.loan_id, l.loan_type_id, l.loan_amount
) balance_data ON lt.loan_type_id = balance_data.loan_type_id
GROUP BY lt.loan_type_id, lt.loan_type_name
ORDER BY average_outstanding_amount DESC;

-- Q23. Which branch performs best and worst by default percentage?
SELECT
    'Best Branch' AS branch_result,
    branch_name,
    default_percentage
FROM vw_branch_default_rate
WHERE default_percentage = (SELECT MIN(default_percentage) FROM vw_branch_default_rate)
UNION
SELECT
    'Worst Branch' AS branch_result,
    branch_name,
    default_percentage
FROM vw_branch_default_rate
WHERE default_percentage = (SELECT MAX(default_percentage) FROM vw_branch_default_rate);

-- Q24. Rank cities by average loan amount.
SELECT
    DENSE_RANK() OVER (ORDER BY average_loan_amount DESC) AS city_amount_rank,
    city_name,
    average_loan_amount,
    total_loans
FROM (
    SELECT
        ci.city_name,
        ROUND(AVG(l.loan_amount), 2) AS average_loan_amount,
        COUNT(l.loan_id) AS total_loans
    FROM cities ci
    INNER JOIN customers c ON ci.city_id = c.city_id
    INNER JOIN loans l ON c.customer_id = l.customer_id
    GROUP BY ci.city_id, ci.city_name
) city_amounts
ORDER BY city_amount_rank;

-- Q25. Who are the top 10 highest-risk customers based on score, default history, and payment lateness?
SELECT
    ROW_NUMBER() OVER (ORDER BY risk_score DESC) AS risk_position,
    customer_id,
    customer_name,
    score_value,
    defaulted_loans,
    avg_days_late,
    risk_score
FROM (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        cs.score_value,
        COUNT(DISTINCT d.loan_id) AS defaulted_loans,
        ROUND(AVG(p.days_late), 2) AS avg_days_late,
        ROUND((850 - cs.score_value) + (AVG(p.days_late) * 2) + (COUNT(DISTINCT d.loan_id) * 100), 2) AS risk_score
    FROM customers c
    INNER JOIN credit_scores cs ON c.customer_id = cs.customer_id
    INNER JOIN loans l ON c.customer_id = l.customer_id
    INNER JOIN payments p ON l.loan_id = p.loan_id
    LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
    GROUP BY c.customer_id, customer_name, cs.score_value
) risk_data
ORDER BY risk_position
LIMIT 10;

-- Q26. Rank branches based on default percentage.
SELECT
    RANK() OVER (ORDER BY default_percentage DESC) AS branch_default_rank,
    branch_name,
    total_loans,
    defaulted_loans,
    default_percentage
FROM vw_branch_default_rate
ORDER BY branch_default_rank;


-- =====================================================================
-- SECTION D | Window Functions                                (Q27-Q29)
-- =====================================================================

-- Q27. Rank loans within each loan type by loan amount.
SELECT
    lt.loan_type_name,
    l.loan_id,
    l.loan_amount,
    RANK() OVER (PARTITION BY lt.loan_type_name ORDER BY l.loan_amount DESC) AS amount_rank_in_type
FROM loans l
INNER JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
ORDER BY lt.loan_type_name, amount_rank_in_type;

-- Q28. What is the running total of defaulted loan amount by default month?
SELECT
    default_month,
    monthly_default_amount,
    SUM(monthly_default_amount) OVER (ORDER BY default_month) AS running_default_amount
FROM (
    SELECT
        DATE_FORMAT(default_date, '%Y-%m') AS default_month,
        SUM(loan_amount) AS monthly_default_amount
    FROM loans
    WHERE loan_status = 'Defaulted'
    AND default_date IS NOT NULL
    GROUP BY DATE_FORMAT(default_date, '%Y-%m')
) monthly_defaults
ORDER BY default_month;

-- Q29. What is the running average of monthly collections?
SELECT
    payment_month,
    monthly_paid_amount,
    ROUND(AVG(monthly_paid_amount) OVER (ORDER BY payment_month), 2) AS running_avg_paid_amount
FROM (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
        SUM(paid_amount) AS monthly_paid_amount
    FROM payments
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
) monthly_payments
ORDER BY payment_month;


-- =====================================================================
-- SECTION E | Subqueries & Set Operations                     (Q30-Q36)
-- =====================================================================

-- Q30. Which customers borrowed more than the average loan amount in their city?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ci.city_name,
    l.loan_id,
    l.loan_amount
FROM customers c
INNER JOIN cities ci ON c.city_id = ci.city_id
INNER JOIN loans l ON c.customer_id = l.customer_id
WHERE l.loan_amount > (
    SELECT AVG(l2.loan_amount)
    FROM customers c2
    INNER JOIN loans l2 ON c2.customer_id = l2.customer_id
    WHERE c2.city_id = c.city_id
)
ORDER BY ci.city_name, l.loan_amount DESC;

-- Q31. Which loans are from cities that have at least two defaulted loans?
SELECT
    l.loan_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ci.city_name,
    l.loan_status,
    l.loan_amount
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
INNER JOIN cities ci ON c.city_id = ci.city_id
WHERE c.city_id IN (
    SELECT c2.city_id
    FROM customers c2
    INNER JOIN loans l2 ON c2.customer_id = l2.customer_id
    WHERE l2.loan_status = 'Defaulted'
    GROUP BY c2.city_id
    HAVING COUNT(l2.loan_id) >= 2
)
ORDER BY ci.city_name, l.loan_amount DESC;

-- Q32. Which customers have credit scores below the overall average credit score?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    cs.score_value,
    cs.credit_band
FROM customers c
INNER JOIN credit_scores cs ON c.customer_id = cs.customer_id
WHERE cs.score_value < (
    SELECT AVG(score_value)
    FROM credit_scores
)
ORDER BY cs.score_value;

-- Q33. What branch and loan type combinations should be reviewed for product strategy?
SELECT
    b.branch_name,
    lt.loan_type_name,
    lt.secured_flag,
    lt.base_interest_rate
FROM branches b
CROSS JOIN loan_types lt
ORDER BY b.branch_name, lt.loan_type_name
LIMIT 20;

-- Q34. Which customers live in the same city and may belong to similar market segments?
SELECT
    CONCAT(c1.first_name, ' ', c1.last_name) AS customer_a,
    CONCAT(c2.first_name, ' ', c2.last_name) AS customer_b,
    ci.city_name
FROM customers c1
INNER JOIN customers c2 ON c1.city_id = c2.city_id AND c1.customer_id < c2.customer_id
INNER JOIN cities ci ON c1.city_id = ci.city_id
ORDER BY ci.city_name, customer_a;

-- Q35. How do default rates compare between secured and unsecured loans?
SELECT
    'Secured Loans' AS loan_security,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM loan_types lt
INNER JOIN loans l ON lt.loan_type_id = l.loan_type_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
WHERE lt.secured_flag = 'Yes'
UNION ALL
SELECT
    'Unsecured Loans' AS loan_security,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM loan_types lt
INNER JOIN loans l ON lt.loan_type_id = l.loan_type_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
WHERE lt.secured_flag = 'No';

-- Q36. Are all loan types represented in the loan portfolio?
SELECT
    lt.loan_type_name,
    COUNT(l.loan_id) AS total_loans,
    MIN(l.loan_amount) AS smallest_loan,
    MAX(l.loan_amount) AS largest_loan
FROM loans l
RIGHT JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
GROUP BY lt.loan_type_id, lt.loan_type_name
ORDER BY total_loans DESC;


-- =====================================================================
-- SECTION F | Joins, Data Quality & Report Metadata           (Q37-Q40)
-- =====================================================================

-- Q37. Which registered customers do not have any loan record?
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    ci.city_name
FROM customers c
LEFT JOIN loans l ON c.customer_id = l.customer_id
INNER JOIN cities ci ON c.city_id = ci.city_id
WHERE l.loan_id IS NULL;

-- Q38. How does payment behavior differ by credit band?
SELECT
    cs.credit_band,
    COUNT(p.payment_id) AS payment_records,
    ROUND(AVG(p.days_late), 2) AS average_days_late,
    COUNT(mp.payment_id) AS missed_payment_records
FROM credit_scores cs
INNER JOIN customers c ON cs.customer_id = c.customer_id
INNER JOIN loans l ON c.customer_id = l.customer_id
INNER JOIN payments p ON l.loan_id = p.loan_id
LEFT JOIN payments mp ON p.payment_id = mp.payment_id AND mp.payment_status = 'Missed'
GROUP BY cs.credit_band
ORDER BY average_days_late DESC;

-- Q39. Which branch and loan type combinations have default rates above 40 percent?
SELECT
    b.branch_name,
    lt.loan_type_name,
    COUNT(l.loan_id) AS total_loans,
    COUNT(d.loan_id) AS defaulted_loans,
    ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) AS default_rate
FROM branches b
INNER JOIN loans l ON b.branch_id = l.branch_id
INNER JOIN loan_types lt ON l.loan_type_id = lt.loan_type_id
LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
GROUP BY b.branch_id, b.branch_name, lt.loan_type_id, lt.loan_type_name
HAVING COUNT(l.loan_id) >= 2
AND ROUND(COUNT(d.loan_id) * 100 / COUNT(l.loan_id), 2) > 40
ORDER BY default_rate DESC;

-- Q40. What are upcoming loan maturity dates and when was this report generated?
SELECT
    NOW() AS report_generated_at,
    CURDATE() AS report_date,
    l.loan_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    l.start_date,
    DATE_ADD(l.start_date, INTERVAL l.tenure_months MONTH) AS maturity_date,
    YEAR(DATE_ADD(l.start_date, INTERVAL l.tenure_months MONTH)) AS maturity_year,
    MONTHNAME(DATE_ADD(l.start_date, INTERVAL l.tenure_months MONTH)) AS maturity_month,
    DAY(DATE_ADD(l.start_date, INTERVAL l.tenure_months MONTH)) AS maturity_day,
    DAYNAME(DATE_ADD(l.start_date, INTERVAL l.tenure_months MONTH)) AS maturity_day_name
FROM loans l
INNER JOIN customers c ON l.customer_id = c.customer_id
ORDER BY maturity_date
LIMIT 10;
