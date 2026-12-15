# HR Analytics & Employee Attrition (Power BI)

**Tools:** Power BI Desktop, Power Query, DAX.

## Dataset and integrity
Published IBM HR Analytics Employee Attrition & Performance benchmark: 1,470 rows and 35 columns. This is a fictional/simulated benchmark, not actual IBM employee records or real workforce data. Original dataset attribution: https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset.

The verified CSV is prepared by prepare_data.py and published by GitHub Actions at data/WA_Fn-UseC_-HR-Employee-Attrition.csv. Review the original dataset terms before redistribution.

## Power BI setup
Import the CSV and name the table Employees. Use PowerQuery/TransformData.pq and measures.dax.

## Report pages
1. Workforce overview — headcount, attrition count and rate.
2. Attrition drivers — department, job role, overtime and business travel.
3. Employee profile — age, tenure, income and satisfaction.
4. Retention view — work-life balance, job involvement and environment satisfaction.

## Limitations
The dataset has no hire or exit dates; do not invent monthly attrition trends or forecasts. Income has no documented currency symbol. The fictional benchmark must not be used for real employment decisions.

## Delivery status
Verified source CSV, Power Query, DAX and report plan are included. A native PBIX still needs to be assembled and saved in Power BI Desktop.
