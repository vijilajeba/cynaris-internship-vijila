# QuickBites Tiffin Service – Project Architecture

## 1. Overview

This document describes the architecture and workflow of the QuickBites Data Analytics project.

The project uses Python-based data processing to inspect, validate, clean and prepare datasets for further business analysis.

## 2. Technology Stack

- Python
- Pandas
- NumPy
- Jupyter Notebook
- Matplotlib
- Seaborn
- VS Code

## 3. Input Data Sources

Three raw CSV datasets are provided:

| Dataset | Records | Columns |
|---|---:|---:|
| Sales Transactions | 1,000 | 11 |
| Product Catalogue | 50 | 7 |
| Customer Profiles | 200 | 10 |

## 4. Project Architecture

The workflow follows these stages:

### Stage 1 – Data Ingestion
- Load CSV files from `data/raw/`.
- Read datasets using Pandas.
- Verify dataset dimensions and column names.

### Stage 2 – Data Exploration
- Inspect data types.
- Check missing values.
- Identify duplicate records.
- Calculate numerical statistics.
- Examine date ranges and unique values.

### Stage 3 – Data Validation
- Validate transaction dates.
- Check customer purchase-date consistency.
- Validate numerical business rules.
- Check Customer ID and Product ID relationships.
- Investigate revenue inconsistencies.

### Stage 4 – Data Cleaning
- Convert date columns into datetime format.
- Preserve original raw datasets.
- Create cleaned copies.
- Flag invalid customer date records.
- Separate valid and invalid customer records.

### Stage 5 – Data Storage
Save processed datasets into `data/processed/`.

Output files:
- sales_cleaned.csv
- products_cleaned.csv
- customers_cleaned.csv
- valid_customers.csv
- invalid_customers.csv

### Stage 6 – Quality Reporting
- Generate before-and-after comparisons.
- Document data quality issues.
- Record assumptions and limitations.
- Prepare the Week 1 Data Quality Report.

## 5. Data Flow

```text
Raw CSV Datasets
       |
       v
Data Ingestion
       |
       v
Exploratory Data Analysis
       |
       v
Data Validation
       |
       v
Data Cleaning
       |
       v
Processed Datasets
       |
       v
Data Quality Report
       |
       v
Future Business Analysis
```

## 6. Data Quality Considerations

The audit identified:

- 42 logically inconsistent customer purchase-date records.
- A mismatch between profile revenue and calculated sales revenue.
- Differences between customer profile order counts and transaction counts.
- Missing cancellation reason information.
- Differences between the supplied dataset domain and the project brief.

These issues are documented rather than corrected using unsupported assumptions.

## 7. Future Development

The architecture supports upcoming project phases:

- Exploratory Data Analysis.
- Sales and product performance analysis.
- Customer segmentation.
- Return analysis.
- Demand forecasting.
- Business recommendations.

## 8. Current Status

Week 1: Data ingestion, auditing, validation and initial processing completed.

Further analytical modules will be added during subsequent internship phases.