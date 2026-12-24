# Data Cleaning Log – Superstore Dataset

## Original Dataset
- Rows: 9,994
- Columns: 21

## Cleaning Steps
1. Removed 11 rows with missing Postal Code values.
2. Checked duplicates; no duplicate rows were found.
3. Detected outliers using the IQR method.
4. Capped outliers in Sales, Quantity, Discount and Profit.
5. Standardised text columns by removing extra spaces and applying title case.

## Final Dataset
- Rows: 9,983
- Columns: 21
- Missing values: 0
- Duplicate rows: 0

## Output
Exported cleaned data as `cleaned_dataset.csv`.