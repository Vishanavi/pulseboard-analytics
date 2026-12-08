# Week 2 – Data Cleaning Log

## 1. Dataset Information
- Dataset: WHO Life Expectancy Dataset
- Original file: life_expectancy_raw.csv
- Total rows: 2938
- Total columns: 22

## 2. Initial Data Inspection
- Loaded the original CSV using Pandas.
- Checked the first five rows.
- Inspected column data types.
- Checked missing values and duplicate records.

## 3. Duplicate Check
- Checked duplicate rows using `df.duplicated().sum()`.
- Duplicate rows found: 0.
- No duplicate rows required removal.

## 4. Missing Value Handling
- Created a working copy using `df.copy()`.
- Identified missing values in numerical columns.
- Used median imputation to handle missing numerical values.
- Verified that all missing values were handled.

## 5. Final Verification
- Final rows: 2938
- Final columns: 22
- Missing values: 0
- Duplicate rows: 0

## 6. Output
- Saved cleaned dataset as `cleaned_life_expectancy.csv'
- Original raw CSV file was kept unchanged.
