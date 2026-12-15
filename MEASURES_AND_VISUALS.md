# HR Analytics — Power BI Build Guide

Import `hr_employee_data.csv` and name the table `Data`. Load `PowerQuery/TransformData.pq` for basic type conversion and trimming. Paste measures from `measures.dax` as individual measures.

## Suggested report pages
1. **Workforce Overview:** Employee Count, Attrition Count, Attrition Rate, department distribution.
2. **Attrition Analysis:** Attrition by Department and Job_Role, tenure bands, age bands.
3. **Employee Profile:** Average Age, Average Tenure, Monthly Income and Job Satisfaction.

## Visuals and slicers
Use KPI cards, a department bar chart, a tenure distribution chart and a matrix by Department and Job_Role. Add slicers for Department, Gender and Job_Role. Use a Date table only if date fields are added later.

## Validation
Confirm Attrition values are coded as Yes/No before using the Attrition Count measure. Validate all percentages using row counts. Synthetic data is for learning only and must not be used to make real employment decisions.

The HTML/CSS page is a portfolio preview. The native PBIX must be created and saved in Power BI Desktop.
