# Credit Risk & Loan Portfolio Analysis using SQL

## Project Overview

This project analyzes 10,000 loan records using MySQL to evaluate portfolio health, repayment behavior, delinquency, at-risk accounts, borrower risk segmentation, and high-risk customer prioritization.

The purpose of this project is to apply SQL concepts in a real business-style credit risk analysis scenario.

## Problem Statement

A financial institution wants to understand the overall health of its loan portfolio and identify borrower segments that may create repayment risk. The analysis focuses on charged-off loans, late payments, at-risk accounts, loan grades, debt-to-income ratio, income segments, loan purpose, state-wise risk, and high-risk customer prioritization.

## Tools Used

- MySQL
- SQL
- MySQL Workbench
- Excel / CSV outputs

## Dataset

- Dataset: Lending Club Loan Data
- Records Analyzed: 10,000 loan records
- Main Table: loans_raw
- Clean View: loans_clean

## SQL Concepts Used

- Data cleaning
- Views
- CASE statements
- CAST and NULLIF
- Aggregate functions
- GROUP BY
- HAVING
- Filtering
- Risk segmentation
- KPI calculation
- Rule-based risk scoring

## Business Questions Answered

1. What is the overall loan portfolio health?
2. What is the charged-off rate, delinquency rate, and at-risk rate?
3. Which loan grades have the highest repayment risk?
4. Does debt-to-income ratio impact borrower risk?
5. Which income segments are riskier?
6. Which loan purposes have higher at-risk rates?
7. Which states show higher geographic credit risk?
8. Which customers should be prioritized for risk monitoring?
9. What is the final executive summary of the portfolio?

## Key Findings

- Total loans analyzed: 10,000
- Total loan amount: 163.62M
- Average loan amount: 16,361.92
- Average interest rate: 12.43%
- Total outstanding balance: 144.59M
- Charged-off loans: 7
- Charged-off rate: 0.07%
- Late loans: 104
- Delinquency rate: 1.04%
- At-risk loans: 178
- At-risk rate: 1.78%
- High-risk customer percentage: 45.86%

## Main Insights

- The confirmed charged-off rate is low at 0.07%, but 178 loans fall into the at-risk category.
- Grade F loans have the highest at-risk rate at 12.07%.
- Low Income borrowers have the highest at-risk rate at 2.18%.
- House-related loans have the highest at-risk rate at 6.62%.
- Debt consolidation loans represent the largest loan exposure at 90.77M.
- North Carolina has the highest state-level at-risk rate at 3.68%.
- A risk-priority list was created to identify customers requiring follow-up action.

## Business Recommendation

The risk team should monitor early warning signals such as grace-period loans, late-payment loans, high DTI borrowers, lower-grade loans, and borrowers with negative credit history. A risk-priority list can help recovery teams take action before accounts move into charge-off status.

## Files Included

- `Credit_Risk_Loan_Portfolio_Analysis.sql` - Complete SQL queries
- `Credit_Risk_SQL_Project_Report_Nikhil_Singh.pdf` - Step-by-step project report
- `outputs/` - CSV outputs from SQL queries
- `screenshots/` - MySQL query output screenshots

## Project Author

Nikhil Singh  
Data Analyst
