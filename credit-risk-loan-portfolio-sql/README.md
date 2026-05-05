# Credit Risk & Loan Portfolio Analysis using SQL

## Project Overview

This project analyzes 10,000 loan records using MySQL to evaluate portfolio health, repayment behavior, delinquency, at-risk accounts, borrower segmentation, and high-risk customer prioritization.

The goal of this project is to demonstrate practical SQL analysis in a finance and credit-risk business scenario.

## Problem Statement

A financial institution wants to understand the health of its loan portfolio and identify borrower segments that may create repayment risk. The analysis focuses on charged-off loans, late payments, at-risk accounts, loan grades, debt-to-income ratio, income segments, loan purpose, state-wise risk, and customer-level risk prioritization.

## Tools Used

- MySQL
- MySQL Workbench
- SQL
- CSV Output Export
- PDF Report

## Dataset

- Dataset: Lending Club Loan Data / loans_full_schema
- Records Analyzed: 10,000 loan records
- Source: OpenIntro
- Raw Table: loans_raw
- Clean View: loans_clean

Dataset source is provided inside the `dataset/` folder.

## SQL Concepts Used

- Data import and cleaning
- Views
- CAST and NULLIF
- CASE statements
- Aggregate functions
- GROUP BY
- HAVING
- Filtering
- KPI calculation
- Risk segmentation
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
- Outstanding balance: 144.59M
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
- A high-risk customer priority list was created using loan status, grade, DTI, delinquency history, bankruptcy records, failed payment history, and outstanding balance.

## Business Recommendation

Although the confirmed default rate is low, the risk team should monitor early warning signals such as grace-period loans, late-payment loans, high DTI borrowers, lower-grade loans, and borrowers with negative credit history. A risk-priority list can help recovery teams take action before accounts move into charge-off status.

## Files Included

- `Credit_Risk_Loan_Portfolio_Analysis.sql` - Complete SQL project queries
- `reports/` - Step-by-step PDF and editable report
- `outputs/` - CSV outputs from the analysis
- `screenshots/` - MySQL result screenshots
- `dataset/` - Dataset source and download information
- `sql_scripts/` - Separate SQL files for each analysis section

## How to Run This Project

1. Download the dataset from the link inside `dataset/dataset_source.txt`.
2. Create a database named `credit_risk_analysis` in MySQL Workbench.
3. Import the CSV as table `loans_raw`.
4. Run the queries from `Credit_Risk_Loan_Portfolio_Analysis.sql` or from the separate files in `sql_scripts/`.
5. Export outputs as CSV and compare with the screenshots folder.

## Author

Nikhil Singh  
Data Analyst
