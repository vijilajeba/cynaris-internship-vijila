# QuickBites Tiffin Service
## Week 1 – Data Quality Audit & Cleaning Report

**Role:** Data Analyst Intern  
**Project:** QuickBites Tiffin Service  
**Phase:** Week 1 – Data Audit & Cleaning  
**Tools:** Python, Pandas, NumPy, Jupyter Notebook

---

## 1. Project Overview

The objective of this phase was to audit, validate and prepare the three datasets provided for the QuickBites Tiffin Service project.

The audit focused on understanding dataset structures, identifying data-quality issues, validating business rules, investigating inconsistencies and preparing processed datasets for further analysis.

## 2. Dataset Overview

| Dataset | Original Rows | Original Columns |
|---|---:|---:|
| Sales Transactions | 1,000 | 11 |
| Product Catalogue | 50 | 7 |
| Customer Profiles | 200 | 10 |

## 3. Tools and Libraries

- Python 3.14
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- VS Code

## 4. Initial Data Profiling

Performed:
- Dataset shape inspection.
- Column and data-type inspection.
- Missing-value analysis.
- Unique-value analysis.
- Duplicate-record checks.
- Numerical descriptive statistics.

### Findings

- No missing values were identified in the three datasets.
- No duplicate rows were identified.
- All three datasets contained the expected number of records.

## 5. Date Validation

The following columns were converted into datetime format:

- Sales: Date
- Customers: First_Purchase_Date
- Customers: Last_Purchase_Date

### Sales Date Findings

| Validation | Result |
|---|---:|
| Earliest Date | 2024-07-02 |
| Latest Date | 2026-06-28 |
| Missing Dates | 0 |
| Future-dated Transactions | 0 |

### Customer Date Findings

A logical inconsistency was identified where First_Purchase_Date was later than Last_Purchase_Date.

| Validation Status | Records |
|---|---:|
| Valid | 158 |
| Invalid | 42 |

The 42 records were flagged using a Date_Validation_Status column.

No dates were manually modified.

## 6. Outlier Investigation

The Interquartile Range (IQR) method was applied to numerical columns.

The selected columns included:

**Sales**
- Units
- Unit_Price
- Discount_Pct

**Products**
- MRP
- COGS
- Stock_Units
- Avg_Monthly_Sales

**Customers**
- Total_Orders
- Total_Revenue

No outliers were detected using the calculated IQR boundaries.

## 7. Business Rule Validation

### Sales

- Units must be greater than zero.
- Unit price must be greater than zero.
- Discount must be between 0 and 100.
- Return_Flag must contain only 0 or 1.

No violations were detected.

### Products

- MRP must be positive.
- COGS must be positive.
- Stock cannot be negative.
- Average monthly sales cannot be negative.
- MRP must not be lower than COGS.

No violations were detected.

### Customers

- Total orders must be positive.
- Total revenue cannot be negative.
- Churned must contain only 0 or 1.
- Customer IDs must not be missing.
- Gender must not be missing.

No violations were detected.

## 8. Referential Integrity

Customer IDs and Product IDs were checked between the Sales Transactions dataset and their corresponding master datasets.

No unmatched Customer IDs or Product IDs were detected.

## 9. Cross-Dataset Validation

### 9.1 Customer Order Count Discrepancy

The Sales dataset contained exactly five transactions per customer.

However, Customer Profiles contained different lifetime order counts.

| Metric | Result |
|---|---:|
| Sales Transactions | 1,000 |
| Customer Profile Orders | 2,307 |
| Unique Customers | 200 |
| Order Count Mismatches | 189 |

CIA clarified that the Sales dataset represents a limited transaction sample, whereas Customer Profiles contains aggregated historical customer information.

**Decision:** Use Customer Profiles Total_Orders for lifetime customer frequency analysis. Do not force transaction counts to match.

### 9.2 Customer Revenue Discrepancy

The initial comparison revealed:

| Metric | Value |
|---|---:|
| Customer Profile Revenue | 4,992,621 |
| Sampled Sales Revenue | 8,021,851.20 |

CIA recommended using Sales Transactions for transaction-level financial reporting and excluding Customer Profiles Total_Revenue from financial KPI reporting until its reliability is established.

## 10. Revenue and Return Analysis

Transaction revenue was calculated using:

Transaction Revenue = Units × Unit Price × (1 − Discount Percentage / 100)

### Results

| Metric | Result |
|---|---:|
| Gross Revenue | 8,021,851.20 |
| Returned Transaction Value | 821,387 |
| Net Revenue | 7,200,464.20 |
| Total Transactions | 1,000 |
| Returned Transactions | 97 |
| Valid Transactions | 903 |
| Return Rate | 9.70% |

**Assumption:** Return_Flag = 1 indicates a fully returned transaction.

### Product Return Analysis

The top returned products included:

| Product ID | Transactions | Returns | Return Rate |
|---|---:|---:|---:|
| P23 | 20 | 6 | 30% |
| P19 | 20 | 5 | 25% |
| P29 | 20 | 5 | 25% |
| P1 | 20 | 4 | 20% |
| P2 | 20 | 3 | 15% |

A total of 81 customers and 44 products were associated with returned transactions.

## 11. Data Cleaning and Processing

The following activities were performed:

1. Converted date columns into datetime format.
2. Added Transaction_Revenue to Sales.
3. Added Date_Validation_Status to Customers.
4. Identified and separately saved valid and invalid customer records.
5. Preserved the original raw datasets.
6. Saved processed datasets in CSV format.

### Processed Files

- sales_cleaned.csv
- products_cleaned.csv
- customers_cleaned.csv
- valid_customers.csv
- invalid_customers.csv

## 12. Before and After Comparison

| Dataset | Before Rows | After Rows | Before Columns | After Columns |
|---|---:|---:|---:|---:|
| Sales | 1,000 | 1,000 | 11 | 12 |
| Products | 50 | 50 | 7 | 7 |
| Customers | 200 | 200 | 10 | 11 |

No records were removed during processing.

## 13. Data Limitations and Assumptions

1. Sales Transactions contains five records per customer and does not represent complete customer purchase history.
2. Customer Profiles contains 42 logically inconsistent purchase-date records.
3. Customer Profile Total_Revenue is excluded from financial KPI reporting due to its discrepancy with sampled transaction revenue.
4. Explicit cancellation reasons are not available in the provided datasets.
5. Return reasons are unavailable.
6. Net revenue calculations assume returned transactions are fully returned.
7. The Sales dataset contains five transactions per customer. However, the available data does not establish whether these represent the most recent five transactions.

## 14. Conclusion

The Week 1 data audit and cleaning phase established the structure, quality and limitations of all three datasets.

The original datasets were preserved, data inconsistencies were investigated, business rules were validated and processed CSV files were generated.

The findings and CIA clarifications provide a documented foundation for the next project phase: Exploratory Data Analysis and KPI development.

**Phase:** Week 1 – Data Audit and Cleaning.

**Status:** Audit and initial processing completed. Final mentor review pending.