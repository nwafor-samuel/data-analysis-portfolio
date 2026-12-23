-- ============================================================================
-- PROJECT: Banking & Loan Default Risk Analysis (PostgreSQL)
-- AUTHOR: Samuel Nwafor (B.Sc. Banking & Finance | NiYA Certified Data Analyst)
-- TOOLS: PostgreSQL, SQL (Joins, Aggregations, CASE Statements)
-- ============================================================================

-- 1. Create Customers & Loans Tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    employment_status VARCHAR(50),
    monthly_income_ngn NUMERIC(12, 2),
    branch VARCHAR(50)
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    loan_type VARCHAR(50),
    loan_amount_ngn NUMERIC(12, 2),
    interest_rate NUMERIC(5, 2),
    loan_status VARCHAR(20) -- 'Paid', 'Active', 'Defaulted'
);

-- 2. Portfolio Summary by Loan Status (Total Loans & Exposure)
SELECT 
    loan_status,
    COUNT(loan_id) AS total_loans,
    SUM(loan_amount_ngn) AS total_exposure_ngn,
    ROUND(AVG(loan_amount_ngn), 2) AS avg_loan_size_ngn
FROM loans
GROUP BY loan_status
ORDER BY total_exposure_ngn DESC;

-- 3. Default Rate by Customer Income Bracket
SELECT 
    CASE 
        WHEN c.monthly_income_ngn < 150000 THEN 'Low Income (< 150k)'
        WHEN c.monthly_income_ngn BETWEEN 150000 AND 400000 THEN 'Middle Income (150k - 400k)'
        ELSE 'High Income (> 400k)'
    END AS income_bracket,
    COUNT(l.loan_id) AS total_loans,
    SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) AS defaulted_loans,
    ROUND(
        100.0 * SUM(CASE WHEN l.loan_status = 'Defaulted' THEN 1 ELSE 0 END) / COUNT(l.loan_id),
        2
    ) AS default_rate_pct
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY income_bracket
ORDER BY default_rate_pct DESC;

-- 4. Branch Performance & High-Risk Account Flagging
SELECT 
    c.branch,
    c.full_name,
    c.monthly_income_ngn,
    l.loan_type,
    l.loan_amount_ngn,
    ROUND((l.loan_amount_ngn / NULLIF(c.monthly_income_ngn, 0)), 2) AS debt_to_income_ratio
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
WHERE l.loan_status IN ('Active', 'Defaulted')
  AND (l.loan_amount_ngn / NULLIF(c.monthly_income_ngn, 0)) > 3.0
ORDER BY debt_to_income_ratio DESC;
