# QuickBites Tiffin Service
## Week 2 – Demand Forecasting and Customer LTV Analysis

**Role:** Data Analyst Intern  
**Phase:** Week 2 – Demand Forecasting and Customer Segmentation  
**Tools:** Python, Pandas, NumPy, Matplotlib, Seaborn, Scikit-learn, Jupyter Notebook

### 1. Project Overview

The objective of Week 2 was to analyse QuickBites Tiffin Service order data, identify demand patterns, develop a four-week demand forecast, segment customers into three spending tiers and investigate cancellation reasons.

### 2. Dataset Overview

| Dataset | Records | Columns |
|---|---:|---:|
| Orders | 54,772 | 9 |
| Daily demand | 183 | 4 |
| Customers | 900 | 4 |
| Menu items | 24 | 4 |

The analysis covered June to November 2026.

### 3. Demand Analysis

Weekday analysis identified Friday and Saturday as the highest-demand days.

- Friday average: 368.08 orders.
- Saturday average: 368.62 orders.
- Sunday average: 210.42 orders.

Monthly demand generally increased from June to October, with October recording 9,910 orders.

### 4. Demand Forecasting

A chronological train-test split was used:

- Training records: 155 days.
- Testing records: 28 days.
- Test period: November 3–30, 2026.

Two forecasting approaches were evaluated.

| Model | Rolling one-day-ahead MAPE |
|---|---:|
| 7-day Moving Average | 15.01% |
| 7-day Seasonal Naive | 4.58% |

The 7-day Seasonal Naive model achieved the best test result, below the required 20% threshold.

### 5. Four-Week Demand Forecast

A seasonal-naive baseline was used to generate a 28-day forecast for December 1–28, 2026.

| Metric | Result |
|---|---:|
| Forecast days | 28 |
| Average predicted daily orders | 323.43 |
| Total predicted orders | 9,056 |

The forecast repeats the last observed seven-day demand pattern.

**Limitation:** The 4.58% MAPE comes from rolling one-day-ahead evaluation. It does not represent independently validated fixed 28-day forecast accuracy.

### 6. Customer LTV Segmentation

Delivered transactions were aggregated by customer to calculate observed spending.

All 900 customers had delivered orders.

Three relative spending tiers were created using the 25th and 75th percentiles.

| Tier | Customers | Average spending |
|---|---:|---:|
| High | 225 | ₹10,653.91 |
| Medium | 450 | ₹8,920.83 |
| Low | 225 | ₹7,298.20 |

These tiers represent observed historical spending, not predictive future customer lifetime value.

### 7. Cancellation Analysis

A total of 4,327 cancelled orders were identified.

| Cancellation reason | Orders |
|---|---:|
| Changed plans | 1,744 |
| Late delivery | 1,335 |
| Payment failed | 591 |
| Duplicate order | 311 |
| Out of stock | 183 |
| Wrong item | 163 |

Changed plans and late delivery were the two leading cancellation reasons.

### 8. Business Recommendations

1. Increase food preparation and delivery capacity on Fridays and Saturdays.
2. Consider flexible order modification options to reduce cancellations caused by changed plans.
3. Improve delivery reliability to address late-delivery cancellations.
4. Develop retention offers for low-spending customer segments.
5. Maintain engagement and loyalty benefits for high-spending customers.

### 9. Generated Outputs

- `01_week2_data_exploration.ipynb`
- `customer_ltv_segments.csv`
- `december_demand_forecast.csv`
- Demand trend and weekday visualisations.
- Actual versus predicted demand chart.
- Cancellation reason chart.
- Customer spending tier chart.

### 10. Limitations

- Forecasting evaluation used rolling one-day-ahead predictions.
- The December forecast repeats the last seven observed days.
- Customer tiers are based on observed spending rather than predicted future value.
- Cancellation reasons describe recorded categories; they do not establish underlying root causes.

### 11. Conclusion

Week 2 analysis identified weekly and monthly demand patterns, achieved a rolling one-day-ahead forecasting MAPE of 4.58%, generated a four-week seasonal baseline forecast, segmented 900 customers into three spending tiers and identified the leading cancellation reasons.

The analysis provides a foundation for demand planning, customer retention and operational improvements.

**Status:** Week 2 analysis and initial deliverables completed. Final mentor review pending.