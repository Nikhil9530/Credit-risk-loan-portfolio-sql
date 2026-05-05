SELECT
    COUNT(*) AS total_loans,
    SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) AS charged_off_loans,
    ROUND(SUM(CASE WHEN loan_status = 'Charged Off' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS charged_off_rate_pct,
    SUM(CASE WHEN loan_status LIKE 'Late%' THEN 1 ELSE 0 END) AS late_loans,
    ROUND(SUM(CASE WHEN loan_status LIKE 'Late%' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS delinquency_rate_pct,
    SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) AS at_risk_loans,
    ROUND(SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct
FROM loans_clean;
