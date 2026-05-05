SELECT
    COUNT(*) AS total_loans,
    ROUND(SUM(loan_amount), 2) AS total_loan_amount,
    ROUND(AVG(loan_amount), 2) AS avg_loan_amount,
    ROUND(AVG(interest_rate), 2) AS avg_interest_rate,
    ROUND(SUM(balance), 2) AS total_outstanding_balance,
    ROUND(SUM(default_flag) * 100.0 / COUNT(*), 2) AS default_rate_pct
FROM loans_clean;
