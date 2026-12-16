# HR Attrition Dashboard — Report Blueprint

## Data validation snapshot
- Rows: 1,470
- Columns: 35
- Unique EmployeeNumber values: 1,470
- Duplicate complete rows: 0
- Blank cells in source CSV: 0
- Attrition = Yes: 237
- Attrition = No: 1,233
- Overall attrition rate: 16.12%
- Departments: Sales, Research & Development, Human Resources
- Job roles: 9

## Page 1 — Executive Overview
Top KPI cards:
1. Headcount
2. Attrition Count
3. Attrition Rate
4. Active Employees
5. Average Tenure (Years)

Visuals:
- Clustered bar: Attrition Count by Department
- Bar: Attrition Count by JobRole
- Donut: Attrition Yes vs No
- 100% stacked bar: Attrition by OverTime

Slicers: Department, Gender, JobRole, BusinessTravel.

## Page 2 — Attrition Drivers
- Bar: Attrition Rate by Department
- Bar: Attrition Rate by JobRole
- Matrix: Department × OverTime with Headcount, Attrition Count and Attrition Rate
- Bar: Attrition Count by BusinessTravel
- Bar: Attrition Count by MaritalStatus

## Page 3 — Employee Profile & Retention
- Column chart: Headcount by Age Band
- Column chart: Attrition Count by Age Band
- Bar: Attrition Count by Tenure Band
- Bar: Attrition Count by JobSatisfaction
- Scatter: YearsAtCompany vs MonthlyIncome; size by JobLevel; legend by Attrition

## Design rules
- Canvas: 16:9.
- Use the included HR_Analytics_Theme.json theme.
- Use navy text, teal for active/workforce metrics, coral for attrition.
- Keep labels readable; sort attrition charts descending.
- Format Attrition Rate as Percentage with 1 decimal place.
- Do not add currency symbols to MonthlyIncome; the source does not document a currency.
- Do not create monthly/yearly attrition trends: the dataset has no hire or exit dates.
- Dataset is a simulated practice benchmark, not real IBM employee records. Do not use it for real hiring or employment decisions.
