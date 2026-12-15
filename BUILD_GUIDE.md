# Power BI HR Attrition — IBM benchmark

## Dataset disclosure
Run `python prepare_data.py` to download the published IBM HR Analytics Employee Attrition & Performance benchmark to `data/WA_Fn-UseC_-HR-Employee-Attrition.csv`. It contains 1,470 fictional/simulated employee records and is not actual employee data from IBM or any employer. The tracked `hr_employee_data.csv` is a small synthetic demo template only.

## Model preparation
Import the downloaded CSV using `PowerQuery/TransformData.pq` after updating the local path. Name the table `Employees`; preserve original field names. Confirm EmployeeNumber is unique and Attrition is Yes/No.

## Measures
Use `measures.dax`:
- Headcount = DISTINCTCOUNT(Employees[EmployeeNumber])
- Attrition Count = CALCULATE([Headcount], Employees[Attrition] = "Yes")
- Attrition Rate = DIVIDE([Attrition Count], [Headcount], 0)
- Average Age = AVERAGE(Employees[Age])
- Average Monthly Income = AVERAGE(Employees[MonthlyIncome])

## Pages
Overview: headcount, attrition count/rate, average age and income.
Demographics: attrition by age band, gender and marital status.
Job analysis: attrition by department, role, overtime and job satisfaction.
Retention: tenure and years since promotion; avoid causal claims.

## Limitations
The benchmark is simulated. It has no hire/exit dates, so do not invent monthly attrition trends. Income has no documented currency. Do not use it for real employment decisions.
**Delivery status:** Starter files are committed. A native .pbix still must be assembled and visually tested in Power BI Desktop.
