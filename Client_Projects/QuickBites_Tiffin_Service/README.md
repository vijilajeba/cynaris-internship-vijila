# QuickBites Tiffin Service – Data Analyst Project

## 1. Project Overview

This project is part of a one-month Data Analyst Internship with QuickBites Tiffin Service.

The objective is to analyze six months of order data, identify business patterns, understand customer behaviour, investigate product performance and develop a four-week demand forecast.

**Current Phase:** Week 1 – Data Audit and Cleaning

## 2. Project Objectives

- Identify peak sales days.
- Analyze popular products and categories.
- Investigate returns and cancellation-related data gaps.
- Perform customer segmentation.
- Analyze customer lifetime value.
- Develop a four-week demand forecast.

## 3. Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Jupyter Notebook
- VS Code
- Git and GitHub

## 4. Dataset Information

Three datasets were provided:

| Dataset | Records | Columns |
|---|---:|---:|
| Sales Transactions | 1,000 | 11 |
| Product Catalogue | 50 | 7 |
| Customer Profiles | 200 | 10 |

Note: The supplied datasets contain generic product categories and business attributes that do not fully match the Tiffin Service project description. This discrepancy is documented as a data limitation.

## 5. Project Structure

```text
QuickBites_Tiffin_Service/
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   └── 01_data_audit.ipynb
│
├── src/
├── tests/
│
├── README.md
├── ARCHITECTURE.md
├── DEPLOYMENT.md
├── WEEK1_DATA_QUALITY_REPORT.md
└── requirements.txt
```

## 6. Week 1 – Data Audit and Cleaning

Activities completed:

- Loaded and inspected all three datasets.
- Checked missing values and duplicate records.
- Examined data types and numerical statistics.
- Converted date columns into datetime format.
- Identified 42 inconsistent customer purchase-date records.
- Performed business rule validation.
- Checked customer and product ID relationships.
- Investigated revenue discrepancies.
- Analyzed transaction returns.
- Created processed datasets.
- Prepared a before-and-after data quality comparison.

## 7. Key Findings

- Sales records: 1,000.
- Product records: 50.
- Customer records: 200.
- Duplicate rows: 0.
- Missing values: 0.
- Invalid customer date records: 42.
- Transaction return rate: 9.7%.

## 8. Data Quality Limitations

- Customer purchase dates contain logical inconsistencies.
- Customer profile revenue differs from calculated transaction revenue.
- Sales transactions and customer profile order counts have different scopes.
- Cancellation reasons are unavailable.
- Return reasons are unavailable.
- The supplied product data does not fully match the stated food-service business context.

These issues have been documented rather than corrected using unsupported assumptions.

## 9. How to Run the Project

1. Clone or download the project repository.
2. Install the required dependencies:

```bash
pip install -r requirements.txt
```

3. Open the project in VS Code.
4. Open `notebooks/01_data_audit.ipynb`.
5. Select the Python environment.
6. Run all notebook cells.

## 10. Upcoming Phases

- Week 2: Exploratory Data Analysis and KPI Development.
- Week 3: Insight Validation and Dashboard Development.
- Week 4: Final Refinement, Recommendations and Project Delivery.

## 11. Project Status

Week 1 data audit and initial processing completed.

Further analysis and forecasting will be developed progressively throughout the internship.
