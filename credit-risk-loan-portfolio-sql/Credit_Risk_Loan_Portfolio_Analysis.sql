CREATE DATABASE credit_risk_analysis;
USE credit_risk_analysis;

SELECT COUNT(*) AS total_records
FROM loans_raw;

# Add Loan ID Column

ALTER TABLE loans_raw
ADD COLUMN loan_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY FIRST;

# Check Imported Columns

SHOW COLUMNS FROM loans_raw;

SELECT COUNT(*) AS total_records
FROM loans_raw;

# Check Loan Status Values

SELECT 
	loan_status,
    COUNT(*) AS total_loans
FROM loans_raw
GROUP BY loan_status
ORDER BY total_loans DESC;

# Create Clean SQL View

CREATE OR REPLACE VIEW loans_clean AS
SELECT
    loan_id,
    state,
    homeownership,
    verified_income,
    loan_purpose,
    application_type,
    grade,
    sub_grade,
    issue_month,
    loan_status,
    
    CAST(NULLIF(emp_length, '') AS DECIMAL(10,2)) AS emp_length,
    CAST(NULLIF(annual_income, '') AS DECIMAL(15,2)) AS annual_income,
    CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) AS debt_to_income,
    CAST(NULLIF(delinq_2y, '') AS DECIMAL(10,2)) AS delinq_2y,
    CAST(NULLIF(earliest_credit_line, '') AS DECIMAL(10,2)) AS earliest_credit_line,
    CAST(NULLIF(inquiries_last_12m, '') AS DECIMAL(10,2)) AS inquiries_last_12m,
    CAST(NULLIF(total_credit_lines, '') AS DECIMAL(10,2)) AS total_credit_lines,
    CAST(NULLIF(open_credit_lines, '') AS DECIMAL(10,2)) AS open_credit_lines,
    CAST(NULLIF(total_credit_limit, '') AS DECIMAL(15,2)) AS total_credit_limit,
    CAST(NULLIF(total_credit_utilized, '') AS DECIMAL(15,2)) AS total_credit_utilized,
    CAST(NULLIF(num_historical_failed_to_pay, '') AS DECIMAL(10,2)) AS num_historical_failed_to_pay,
    CAST(NULLIF(public_record_bankrupt, '') AS DECIMAL(10,2)) AS public_record_bankrupt,
    CAST(NULLIF(loan_amount, '') AS DECIMAL(15,2)) AS loan_amount,
    CAST(NULLIF(term, '') AS DECIMAL(10,2)) AS term,
    CAST(NULLIF(interest_rate, '') AS DECIMAL(10,2)) AS interest_rate,
    CAST(NULLIF(installment, '') AS DECIMAL(15,2)) AS installment,
    CAST(NULLIF(balance, '') AS DECIMAL(15,2)) AS balance,
    CAST(NULLIF(paid_total, '') AS DECIMAL(15,2)) AS paid_total,
    CAST(NULLIF(paid_principal, '') AS DECIMAL(15,2)) AS paid_principal,
    CAST(NULLIF(paid_interest, '') AS DECIMAL(15,2)) AS paid_interest,
    CAST(NULLIF(paid_late_fees, '') AS DECIMAL(15,2)) AS paid_late_fees,

    CASE 
        WHEN loan_status IN ('Charged Off', 'Default') THEN 1
        ELSE 0
    END AS default_flag,

    CASE
        WHEN CAST(NULLIF(annual_income, '') AS DECIMAL(15,2)) < 40000 THEN 'Low Income'
        WHEN CAST(NULLIF(annual_income, '') AS DECIMAL(15,2)) BETWEEN 40000 AND 80000 THEN 'Middle Income'
        WHEN CAST(NULLIF(annual_income, '') AS DECIMAL(15,2)) > 80000 THEN 'High Income'
        ELSE 'Unknown'
    END AS income_segment,

    CASE
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) < 10 THEN 'Low DTI'
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) BETWEEN 10 AND 25 THEN 'Medium DTI'
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) > 25 THEN 'High DTI'
        ELSE 'Unknown'
    END AS dti_segment,

    CASE
        WHEN CAST(NULLIF(total_credit_limit, '') AS DECIMAL(15,2)) > 0 
        THEN ROUND(
            CAST(NULLIF(total_credit_utilized, '') AS DECIMAL(15,2)) /
            CAST(NULLIF(total_credit_limit, '') AS DECIMAL(15,2)) * 100, 
            2
        )
        ELSE NULL
    END AS credit_utilization_pct,

    CASE
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) > 25
          OR CAST(NULLIF(delinq_2y, '') AS DECIMAL(10,2)) > 0
          OR CAST(NULLIF(public_record_bankrupt, '') AS DECIMAL(10,2)) > 0
          OR CAST(NULLIF(num_historical_failed_to_pay, '') AS DECIMAL(10,2)) > 0
        THEN 'High Risk'

        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) BETWEEN 15 AND 25
        THEN 'Medium Risk'

        ELSE 'Low Risk'
    END AS risk_segment
    

FROM loans_raw;

# Test Clean View

SELECT *
FROM loans_clean
LIMIT 10;
    
SELECT COUNT(*) AS total_clean_records
FROM loans_clean;

# Health KPI query.

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    ROUND(SUM(balance), 2) AS total_outstanding_balance,
    ROUND(SUM(default_flag) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM loans_clean;    

SELECT 
    loan_status,
    COUNT(*) AS total_loans
FROM loans_raw
GROUP BY loan_status
ORDER BY total_loans DESC;

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    ROUND(SUM(balance), 2) AS total_outstanding_balance,
    ROUND(SUM(default_flag) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM loans_clean;

# Early Risk & Delinquency Analysis

SELECT
    COUNT(*) AS total_loans,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status LIKE 'Late%' THEN 1 
        ELSE 0 
    END) AS late_loans,

    ROUND(SUM(CASE 
        WHEN loan_status LIKE 'Late%' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS delinquency_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period', 
            'Late (16-30 days)', 
            'Late (31-120 days)', 
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period', 
            'Late (16-30 days)', 
            'Late (31-120 days)', 
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct
FROM loans_clean;


# Loan Grade Risk

SELECT
    grade,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct

FROM loans_clean
GROUP BY grade
ORDER BY at_risk_rate_pct DESC;

# Risk by DTI Segment

SELECT
    dti_segment,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(debt_to_income), 2) AS avg_dti,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct

FROM loans_clean
GROUP BY dti_segment
ORDER BY at_risk_rate_pct DESC;

# Income Segment Risk Analysis

SELECT
    income_segment,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(annual_income), 2) AS avg_annual_income,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(debt_to_income), 2) AS avg_dti,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct

FROM loans_clean
GROUP BY income_segment
ORDER BY at_risk_rate_pct DESC;

# Loan Purpose Risk Analysis

SELECT
    loan_purpose,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(debt_to_income), 2) AS avg_dti,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct

FROM loans_clean
GROUP BY loan_purpose
HAVING COUNT(*) >= 50
ORDER BY at_risk_rate_pct DESC;

# State-Wise Risk & Exposure Analysis

SELECT
    state,
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct

FROM loans_clean
GROUP BY state
HAVING COUNT(*) >= 100
ORDER BY at_risk_rate_pct DESC
LIMIT 10;

# High-Risk Customer Priority List

SELECT
    loan_id,
    state,
    loan_status,
    grade,
    sub_grade,
    loan_purpose,
    annual_income,
    debt_to_income,
    loan_amount,
    interest_rate,
    balance,
    income_segment,
    dti_segment,
    risk_segment,
    delinq_2y,
    public_record_bankrupt,
    num_historical_failed_to_pay,

    CASE
        WHEN loan_status = 'Charged Off' THEN 100
        WHEN loan_status = 'Late (31-120 days)' THEN 80
        WHEN loan_status = 'Late (16-30 days)' THEN 60
        WHEN loan_status = 'In Grace Period' THEN 40
        ELSE 0
    END
    +
    CASE
        WHEN grade IN ('F', 'G') THEN 30
        WHEN grade IN ('D', 'E') THEN 20
        WHEN grade = 'C' THEN 10
        ELSE 0
    END
    +
    CASE
        WHEN debt_to_income > 25 THEN 20
        WHEN debt_to_income BETWEEN 15 AND 25 THEN 10
        ELSE 0
    END
    +
    CASE
        WHEN delinq_2y > 0 THEN 15 ELSE 0
    END
    +
    CASE
        WHEN public_record_bankrupt > 0 THEN 20 ELSE 0
    END
    +
    CASE
        WHEN num_historical_failed_to_pay > 0 THEN 15 ELSE 0
    END AS risk_score

FROM loans_clean
WHERE loan_status IN (
    'In Grace Period',
    'Late (16-30 days)',
    'Late (31-120 days)',
    'Charged Off'
)
ORDER BY risk_score DESC, balance DESC
LIMIT 25;

# Final Executive Summary Query

SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    ROUND(SUM(balance), 2) AS total_outstanding_balance,

    SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) AS charged_off_loans,

    ROUND(SUM(CASE 
        WHEN loan_status = 'Charged Off' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,

    SUM(CASE 
        WHEN loan_status LIKE 'Late%' THEN 1 
        ELSE 0 
    END) AS late_loans,

    ROUND(SUM(CASE 
        WHEN loan_status LIKE 'Late%' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS delinquency_rate_pct,

    SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) AS at_risk_loans,

    ROUND(SUM(CASE 
        WHEN loan_status IN (
            'In Grace Period',
            'Late (16-30 days)',
            'Late (31-120 days)',
            'Charged Off'
        ) THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct,

    ROUND(SUM(CASE 
        WHEN risk_segment = 'High Risk' THEN 1 
        ELSE 0 
    END) * 100.0 / COUNT(*), 2) AS high_risk_customer_pct

FROM loans_clean;