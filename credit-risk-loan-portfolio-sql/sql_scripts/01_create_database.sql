CREATE DATABASE IF NOT EXISTS credit_risk_analysis;
USE credit_risk_analysis;
-- Import loans_full_schema.csv into a table named loans_raw.
-- During import, keep raw columns as TEXT to avoid import failures.
