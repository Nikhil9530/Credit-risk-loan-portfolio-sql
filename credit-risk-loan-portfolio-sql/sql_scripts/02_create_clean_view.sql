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
    CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END AS default_flag,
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
        THEN ROUND(CAST(NULLIF(total_credit_utilized, '') AS DECIMAL(15,2)) /
                   CAST(NULLIF(total_credit_limit, '') AS DECIMAL(15,2)) * 100, 2)
        ELSE NULL
    END AS credit_utilization_pct,
    CASE
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) > 25
          OR CAST(NULLIF(delinq_2y, '') AS DECIMAL(10,2)) > 0
          OR CAST(NULLIF(public_record_bankrupt, '') AS DECIMAL(10,2)) > 0
          OR CAST(NULLIF(num_historical_failed_to_pay, '') AS DECIMAL(10,2)) > 0
        THEN 'High Risk'
        WHEN CAST(NULLIF(debt_to_income, '') AS DECIMAL(10,2)) BETWEEN 15 AND 25 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_segment
FROM loans_raw;
