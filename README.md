<div align="center">

# 🏦 Loan Default Risk Analysis using SQL

### Assessing borrower risk, default behavior, and portfolio health for a retail banking loan book

![SQL](https://img.shields.io/badge/SQL-MySQL_8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-8-blue?style=for-the-badge)
![Queries](https://img.shields.io/badge/Business_Queries-40-orange?style=for-the-badge)
![Domain](https://img.shields.io/badge/Domain-Banking_%7C_Finance-critical?style=for-the-badge)

</div>

<p align="center">
  <img src="Images/ER_Diagram.png" alt="Loan Default Risk Analysis — Entity Relationship Diagram" width="850">
</p>

---

## 📑 Table of Contents

- [Business Problem](#-business-problem)
- [Objective](#-objective)
- [Banking Scenario](#-banking-scenario)
- [Dataset Description](#-dataset-description)
- [Database Design](#-database-design)
- [ER Diagram](#-er-diagram)
- [SQL Concepts Used](#-sql-concepts-used)
- [Business Questions](#-business-questions)
- [Data Cleaning](#-data-cleaning)
- [Views](#-views)
- [Transactions](#-transactions)
- [Key Findings](#-key-findings)
- [Insights](#-insights--recommendations)
- [Future Scope](#-future-scope)
- [Repository Structure](#-repository-structure)
- [How to Run](#-how-to-run)
- [Screenshots](#-screenshots)
- [Technologies](#-technologies)
- [Author](#-author)
- [License](#-license)

---

## 💼 Business Problem

Retail lending desks carry a portfolio of loans across multiple products (home, auto, personal, education, and small-business loans) issued through a network of branches. Some borrowers fall behind on payments, and a subset eventually **default** — a direct hit to the bank's balance sheet.

Without a structured way to query this data, risk teams cannot easily answer questions like:

- Which loan products, branches, or borrower segments carry the highest default risk?
- How much money is actually at stake, and where is it concentrated?
- Which customers should be flagged for proactive collections or credit review?

This project builds that structured, query-ready foundation using pure SQL.

## 🎯 Objective

Design and query a normalized relational database that lets a bank's risk & analytics team:

1. Track loans, repayments, and defaults across the full customer lifecycle.
2. Quantify default risk by product, branch, geography, income, employment type, and credit band.
3. Surface high-risk customers and underperforming branches for action.
4. Demonstrate production-style SQL — clean schema design, views, transactions, window functions, and subqueries — on a realistic banking dataset.

## 🏛 Banking Scenario

> A mid-sized retail bank operates **8 branches** across **10 Indian cities**, offering **5 loan products** (secured: Home & Auto; unsecured: Personal, Education, Small Business). The risk analytics team has been asked to build a SQL-based reporting layer on top of the core lending system to monitor **default risk** across the portfolio and identify where the bank is most exposed.

This repository plays the role of that analytics team: from raw transactional tables to a documented, query-ready risk reporting layer.

## 🗂 Dataset Description

All data lives in [`Dataset/`](Dataset/) as CSVs (also seeded via [`03_Insert_Data.sql`](SQL%20Scripts/03_Insert_Data.sql)). The values were authored directly for this project — with one deliberately "dirty" record (an untrimmed, mixed-case email) used to demonstrate the data-cleaning step.

| File | Rows | Description |
|---|---|---|
| `cities.csv` | 10 | City, state, and region lookup |
| `branches.csv` | 8 | Branch name, home city, manager, opening date |
| `loan_types.csv` | 5 | Product catalogue — secured flag, base rate, max tenure |
| `customers.csv` | 40 | Borrower demographics and contact info |
| `employment_details.csv` | 40 | Employment type, employer, income, job tenure |
| `credit_scores.csv` | 40 | Bureau score snapshot and credit band |
| `loans.csv` | 50 | One row per disbursed loan — amount, rate, tenure, status |
| `payments.csv` | 80 | Repayment transactions — due vs. paid, status, days late |

## 🧱 Database Design

The schema is a classic **star-like OLTP design**: `customers` sits at the center, linked out to `employment_details` and `credit_scores` (1:N each), while `loans` is the core fact table referencing `customers`, `branches`, and `loan_types`. `payments` hangs off `loans` as the repayment history.

| Table | Primary Key | Foreign Keys |
|---|---|---|
| `cities` | `city_id` | — |
| `branches` | `branch_id` | `city_id → cities` |
| `loan_types` | `loan_type_id` | — |
| `customers` | `customer_id` | `city_id → cities` |
| `employment_details` | `employment_id` | `customer_id → customers` |
| `credit_scores` | `credit_score_id` | `customer_id → customers` |
| `loans` | `loan_id` | `customer_id → customers`, `branch_id → branches`, `loan_type_id → loan_types` |
| `payments` | `payment_id` | `loan_id → loans` |

<p align="center">
  <img src="Images/Database_Schema.png" alt="Database schema with column data types" width="750">
</p>

## 🔗 ER Diagram

The full entity-relationship diagram (crow's-foot notation, PK/FK labeled) is shown at the top of this README and saved at [`Images/ER_Diagram.png`](Images/ER_Diagram.png).

## 🧠 SQL Concepts Used

| Category | Concepts |
|---|---|
| **DDL** | `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE ... ADD FOREIGN KEY`, `TRUNCATE`, `DROP` |
| **DML** | Multi-row `INSERT`, `UPDATE` (with `WHERE`), data-cleaning functions |
| **Joins** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, self-join, `CROSS JOIN` |
| **Aggregation** | `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| **Subqueries** | Scalar, correlated, and derived-table subqueries |
| **Window Functions** | `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, running `SUM()`/`AVG() OVER()` |
| **Set Operations** | `UNION`, `UNION ALL` |
| **String Functions** | `CONCAT`, `TRIM`, `UPPER`, `LOWER`, `REPLACE`, `LEFT`, `RIGHT`, `MID`, `LENGTH` |
| **Date Functions** | `DATE_ADD`, `DATE_FORMAT`, `YEAR`, `MONTH`, `MONTHNAME`, `DAYNAME`, `CURDATE`, `NOW` |
| **Views** | `CREATE VIEW`, `CREATE OR REPLACE VIEW`, `DROP VIEW` |
| **Transactions** | `START TRANSACTION`, `SAVEPOINT`, `ROLLBACK TO SAVEPOINT`, `ROLLBACK`, `COMMIT` |

## ❓ Business Questions

[`05_Business_Queries.sql`](SQL%20Scripts/05_Business_Queries.sql) answers **40 real analyst questions**, organized into six sections:

| Section | Questions | Focus |
|---|---|---|
| A — Portfolio Overview & Aggregations | Q01–Q10 | Loan status mix, totals, standardization |
| B — Segmentation & Risk Drivers | Q11–Q20 | Age, income, employment, tenure, loss estimation |
| C — Time Intelligence & Aggregated Views | Q21–Q26 | Default seasonality, outstanding balances, branch ranking |
| D — Window Functions | Q27–Q29 | Ranking loans, running totals, running averages |
| E — Subqueries & Set Operations | Q30–Q36 | Above-average borrowers, city/product patterns |
| F — Joins, Data Quality & Reporting | Q37–Q40 | Missing records, payment behavior, maturity schedule |

A sample (Q25 — top 10 highest-risk customers):

```sql
SELECT
    ROW_NUMBER() OVER (ORDER BY risk_score DESC) AS risk_position,
    customer_id, customer_name, score_value,
    defaulted_loans, avg_days_late, risk_score
FROM (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        cs.score_value,
        COUNT(DISTINCT d.loan_id) AS defaulted_loans,
        ROUND(AVG(p.days_late), 2) AS avg_days_late,
        ROUND((850 - cs.score_value) + (AVG(p.days_late) * 2)
              + (COUNT(DISTINCT d.loan_id) * 100), 2) AS risk_score
    FROM customers c
    INNER JOIN credit_scores cs ON c.customer_id = cs.customer_id
    INNER JOIN loans l ON c.customer_id = l.customer_id
    INNER JOIN payments p ON l.loan_id = p.loan_id
    LEFT JOIN loans d ON l.loan_id = d.loan_id AND d.loan_status = 'Defaulted'
    GROUP BY c.customer_id, customer_name, cs.score_value
) risk_data
ORDER BY risk_position
LIMIT 10;
```

## 🧹 Data Cleaning

[`04_Data_Cleaning.sql`](SQL%20Scripts/04_Data_Cleaning.sql) standardizes the raw data before analysis:

1. **Emails** — trimmed and lower-cased (`LOWER(TRIM(email))`) to fix stray whitespace / mixed casing.
2. **Employer names** — `Pvt. Ltd.` expanded to `Private Limited` for report-ready output.
3. **Risk repricing** — a `+0.25%` interest-rate adjustment applied to already-defaulted, higher-risk unsecured products (Personal & Small Business loans).

## 👁 Views

Two reusable views back the reporting layer ([`06_Views.sql`](SQL%20Scripts/06_Views.sql)):

- **`vw_loan_customer_profile`** — one row per loan with every dimension flattened in (customer, city, branch, product, employment, credit score). The single view most reports would query from.
- **`vw_branch_default_rate`** — branch-level scorecard (total loans, defaulted loans, default %), used by the branch-ranking business questions (Q23, Q26).

## 🔄 Transactions

[`07_Transactions.sql`](SQL%20Scripts/07_Transactions.sql) demonstrates safe multi-statement control:

- **Savepoint recovery** — a phone-number correction is committed, but a second, incorrect update is rolled back *only to the savepoint*, preserving the good change.
- **Full rollback** — an exploratory repricing + payment-status change is entirely discarded with `ROLLBACK`.
- A disposable **DDL practice table** shows `TRUNCATE` and `DROP TABLE` without touching the core schema.

## 📊 Key Findings

*(figures computed directly from this project's dataset)*

- **34% overall default rate** — 17 of 50 loans in the book have defaulted.
- **Unsecured loans default far more than secured ones**: 56.7% default rate (Personal/Education/Small Business) vs. **0%** for secured Home & Auto loans.
- **Employment type is the strongest single risk signal**: Contract and Student borrowers default 100% of the time in this sample; Salaried borrowers default **0%** of the time.
- **Shorter tenure = higher risk**: loans of 36 months or less default at 64.3%, while loans over 120 months (long-tenure Home Loans) show 0% defaults.
- **Ahmedabad CG Road Branch** has the worst branch-level default rate (66.7%), while **Chennai Mount Road** and **Pune Shivaji Nagar** show 0%.
- **Poor credit-band borrowers pay 82.4 days late on average**, versus 0 days for Good/Very Good/Excellent bands.
- **Small Business Loans drive the largest estimated loss** (₹45.5L of the ~₹90L in defaulted principal is uncollected), ahead of Personal and Education Loans.

## 💡 Insights & Recommendations

- **Tighten underwriting on unsecured products for non-salaried applicants** — this single combination (unsecured + non-salaried) accounts for a disproportionate share of defaults.
- **Use tenure as an underwriting lever**, not just a pricing one — short-tenure unsecured loans are the riskiest cohort in this book.
- **Branch-level review**, not just product-level, matters: two branches carry 50%+ default rates while others show none, suggesting local underwriting or portfolio-mix differences worth investigating.
- **Credit band remains a strong early-warning signal** for collections prioritization — Poor-band borrowers are consistently the latest payers.

## 🚀 Future Scope

- Extend the dataset with a larger, multi-year loan book to support cohort and vintage analysis.
- Add a `collections_notes` / `loan_officer` table for operational risk tracking.
- Build a BI dashboard (Power BI / Tableau) on top of `vw_loan_customer_profile` and `vw_branch_default_rate`.
- Introduce stored procedures for monthly default-rate refresh jobs.
- Add a logistic-regression style probability-of-default score computed in Python, validated against the SQL-derived `risk_score`.

## 📁 Repository Structure

```
Loan-Default-Risk-Analysis/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── SQL Scripts/
│   ├── 01_Database.sql
│   ├── 02_Create_Tables.sql
│   ├── 03_Insert_Data.sql
│   ├── 04_Data_Cleaning.sql
│   ├── 05_Business_Queries.sql
│   ├── 06_Views.sql
│   └── 07_Transactions.sql
│
├── Dataset/
│   ├── customers.csv
│   ├── loans.csv
│   ├── branches.csv
│   ├── loan_types.csv
│   ├── cities.csv
│   ├── employment_details.csv
│   ├── credit_scores.csv
│   └── payments.csv
│
├── Images/
│   ├── ER_Diagram.png
│   ├── Database_Schema.png
│   ├── Query_Output_1.png
│   └── Query_Output_2.png
│
└── docs/
    └── Project_Report.pdf
```

## ▶️ How to Run

1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/Loan-Default-Risk-Analysis.git
   cd Loan-Default-Risk-Analysis
   ```
2. **Open a MySQL client** (MySQL Workbench, CLI, or DBeaver) and run the scripts **in order**:
   ```sql
   SOURCE SQL Scripts/01_Database.sql;
   SOURCE SQL Scripts/02_Create_Tables.sql;
   SOURCE SQL Scripts/03_Insert_Data.sql;
   SOURCE SQL Scripts/04_Data_Cleaning.sql;
   SOURCE SQL Scripts/06_Views.sql;
   SOURCE SQL Scripts/05_Business_Queries.sql;
   SOURCE SQL Scripts/07_Transactions.sql;
   ```
   > `06_Views.sql` is run before `05_Business_Queries.sql` because Q23 and Q26 depend on `vw_branch_default_rate`.
3. **Explore** — every business question in `05_Business_Queries.sql` can be run independently once steps 1–4 are complete.

## 🖼 Screenshots

<p align="center">
  <img src="Images/Query_Output_1.png" alt="Query output — loans by status" width="700"><br>
  <em>Q01 — Loan count by status</em>
</p>

<p align="center">
  <img src="Images/Query_Output_2.png" alt="Query output — top 10 highest-risk customers" width="700"><br>
  <em>Q25 — Top 10 highest-risk customers (window function ranking)</em>
</p>

## 🛠 Technologies

![MySQL](https://img.shields.io/badge/MySQL-00000F?style=flat-square&logo=mysql&logoColor=white)
![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)

- **Database**: MySQL 8.0 (window functions, CTEs-compatible syntax)
- **Modeling**: Third normal form (3NF) relational schema, 8 tables
- **Diagramming**: Graphviz (ER & schema diagrams)

## 👤 Author

**Pranav Pansande**
Final-year B.A. Economics & Statistics student, preparing for the CAT exam with a focus on Finance & Analytics.

## 📄 License

This project is licensed under the [MIT License](LICENSE) — free to use, modify, and share with attribution.

---

<div align="center">

If this project was useful, consider ⭐ starring the repository.

</div>
