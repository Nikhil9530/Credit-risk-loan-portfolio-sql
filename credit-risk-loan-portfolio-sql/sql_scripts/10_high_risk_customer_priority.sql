SELECT loan_id, state, loan_status, grade, sub_grade, loan_purpose, annual_income,
       debt_to_income, loan_amount, interest_rate, balance, income_segment, dti_segment, risk_segment,
       delinq_2y, public_record_bankrupt, num_historical_failed_to_pay,
       CASE WHEN loan_status = 'Charged Off' THEN 100
            WHEN loan_status = 'Late (31-120 days)' THEN 80
            WHEN loan_status = 'Late (16-30 days)' THEN 60
            WHEN loan_status = 'In Grace Period' THEN 40 ELSE 0 END
       + CASE WHEN grade IN ('F','G') THEN 30 WHEN grade IN ('D','E') THEN 20 WHEN grade = 'C' THEN 10 ELSE 0 END
       + CASE WHEN debt_to_income > 25 THEN 20 WHEN debt_to_income BETWEEN 15 AND 25 THEN 10 ELSE 0 END
       + CASE WHEN delinq_2y > 0 THEN 15 ELSE 0 END
       + CASE WHEN public_record_bankrupt > 0 THEN 20 ELSE 0 END
       + CASE WHEN num_historical_failed_to_pay > 0 THEN 15 ELSE 0 END AS risk_score
FROM loans_clean
WHERE loan_status IN ('In Grace Period','Late (16-30 days)','Late (31-120 days)','Charged Off')
ORDER BY risk_score DESC, balance DESC
LIMIT 25;
