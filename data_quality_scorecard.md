# Superstore Data Quality Scorecard

## Dataset Overview
- Total Records: 9,994
- Total Columns: 21
- Missing Values: 11 (Postal Code)
- Duplicate Rows: 0

## Six Data Quality Dimensions

| Dimension | Result | Observation |
|---|---|---|
| Completeness | Needs Improvement | 11 missing Postal Codes |
| Uniqueness | Pass | No duplicate Row IDs |
| Validity | Pass | Date, Sales, Quantity and Discount rules checked |
| Consistency | Pass | Region values follow approved categories |
| Accuracy | Not Verified | Requires comparison with source records |
| Timeliness | Not Verified | Source update frequency not available |

## Great Expectations Results

- Total Expectations: 8
- Passed: 5
- Failed: 3
- Overall Validation: Failed (deliberate test errors)

### Injected Errors
1. Sales = -100
2. Quantity = 0
3. Discount = 1.5

All three errors were detected successfully.

## PII Classification
- Customer Name: Personal Data
- Customer ID: Personal Identifier
- Postal Code: Indirect Identifier
- City and State: Indirect Identifiers

## Recommendations
- Investigate missing Postal Codes with the source system.
- Restrict access to customer identifiers.
- Validate data before loading it into production.
- Schedule regular quality checks.
- Monitor data freshness and accuracy.