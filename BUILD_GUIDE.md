# Power BI HR Attrition — IBM sample

## Dataset disclosure
This project uses the IBM HR Analytics Employee Attrition & Performance sample, a fictional/simulated dataset for analytics practice. It is not actual employee records from a real company. State this clearly in the report and portfolio.

## Model preparation
Import the repository's HR CSV. Check the actual headers and data types before building visuals. Use one employee row per EmployeeNumber; confirm uniqueness. Treat Attrition as a categorical outcome, not a causal explanation.

## Suggested measures (adapt names to the imported table)
- Employee Count = DISTINCTCOUNT(HR[EmployeeNumber])
- Attrition Count = CALCULATE([Employee Count], HR[Attrition] = "Yes")
- Attrition Rate = DIVIDE([Attrition Count], [Employee Count])
- Average Age = AVERAGE(HR[Age])
- Average Monthly Income = AVERAGE(HR[MonthlyIncome])

## Pages
Overview: headcount, attrition count/rate, average age and income.
Demographics: attrition by age band, gender and marital status.
Job analysis: attrition by department, role, overtime and job satisfaction.
Retention: tenure and years since promotion; avoid causal claims.

**Delivery status:** Build and save the native .pbix in Power BI Desktop; verify all field names against the CSV first. Sample data is simulated.
