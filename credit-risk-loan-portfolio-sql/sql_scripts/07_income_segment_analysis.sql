SELECT income_segment, COUNT(*) AS total_loans,
       ROUND(SUM(loan_amount), 2) AS total_loan_amount,
       ROUND(AVG(annual_income), 2) AS avg_annual_income,
       ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
       ROUND(AVG(debt_to_income), 2) AS avg_dti,
       SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) AS at_risk_loans,
       ROUND(SUM(CASE WHEN loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off') THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS at_risk_rate_pct
FROM loans_clean
GROUP BY income_segment
ORDER BY at_risk_rate_pct DESC;
