# HR Analytics — Power BI Build Guide

Run `python prepare_data.py` to download the published IBM HR Analytics practice benchmark to `data/WA_Fn-UseC_-HR-Employee-Attrition.csv`. The 30-row `hr_employee_data.csv` is a synthetic template and is not the final analysis source.

In Power BI Desktop, use `PowerQuery/TransformData.pq` after updating its local path. Name the table `Employees`. Use measures in `measures.dax`, which reference the original IBM benchmark fields.

## Suggested report pages
1. **Workforce Overview:** Headcount, Attrition Count, Attrition Rate and department mix.
2. **Attrition Analysis:** Attrition by Department, JobRole, OverTime and tenure.
3. **Employee Profile:** Age, YearsAtCompany, MonthlyIncome and JobSatisfaction.

## Visuals and slicers
Use KPI cards, department and job-role bar charts, overtime split, tenure distribution and satisfaction matrix. Add slicers for Department, Gender, JobRole and OverTime.

## Limitations
The IBM dataset is fictional/simulated and not actual IBM workforce data. It has no hire/exit dates, so do not create monthly trends or forecasts. The income fields have no documented currency; avoid currency symbols. Do not use this dataset for real employment decisions.
