SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    ROUND(SUM(balance), 2) AS total_outstanding_balance,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_loans,
    ROUND(SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,
    SUM(CASE WHEN loan_status LIKE 'Late%' THEN 1 ELSE 0 END) AS late_loans,
    ROUND(SUM(CASE WHEN loan_status LIKE 'Late%' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delinquency_rate_pct,
    SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) AS at_risk_loans,
    ROUND(SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct,
    ROUND(SUM(CASE WHEN risk_segment = 'High Risk' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS high_risk_customer_pct
FROM loans_clean;
