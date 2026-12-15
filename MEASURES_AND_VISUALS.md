# Power BI measures

Create a table named `hr_employee_data` after importing the CSV. Rename the table to `Data` or adjust the table name in these measures.

```dax
Total Records = COUNTROWS(Data)
Distinct IDs = DISTINCTCOUNT(Data[Employee_ID])
```

## Suggested visuals
- KPI cards for total records and relevant averages/rates.
- Column chart by department/category.
- Line chart by month (create a proper Date table for a full model).
- Slicers for department, category, date and segment where relevant.
- Detail table for drill-through.

## Modeling notes
Set date and numeric data types correctly. Use a star schema and a dedicated Date table for a production-quality report. Validate all percentages against the underlying row counts.
