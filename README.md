# HR Analytics & Employee Attrition (Power BI)

**Tools:** Power BI Desktop, Power Query and DAX.

## Dataset and integrity
The tracked `hr_employee_data.csv` is a small **synthetic practice dataset created for this repository**. It is not the IBM HR Analytics dataset and does not represent real employees or an actual company. Use it only to test Power BI transformations and visuals.

For a more substantial published benchmark, the IBM HR Analytics Employee Attrition & Performance dataset is available from its public Kaggle dataset page:
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
That IBM dataset is also fictional/simulated, not real employee records. Download it separately, retain its attribution and use its actual column names; the repository's small CSV and starter measures do not automatically match it.

## Analysis
- Headcount and attrition rate
- Attrition by department and job role
- Tenure, income and job satisfaction
- Demographic and overtime patterns where the selected dataset contains those fields

See `MEASURES_AND_VISUALS.md` and `project_artifacts/HR_Analytics_Measures.dax`.

## Report status
A report plan, starter CSV, Power Query and DAX are included. A finished `.pbix` and verified screenshots are **not included yet**. Validate measures against the selected dataset before building the final report.
