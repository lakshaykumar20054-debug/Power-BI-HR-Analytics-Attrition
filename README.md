# HR Analytics & Employee Attrition (Power BI)

**Tools:** Power BI Desktop, Power Query and DAX.

## Dataset and integrity
The project uses the published **IBM HR Analytics Employee Attrition & Performance** benchmark (1,470 records, 35 columns). It is a fictional/simulated analytics dataset, not actual IBM employee records or real workforce data.

Run `python prepare_data.py` to download the published CSV from a public GitHub mirror of the Kaggle dataset. The Kaggle dataset page is the dataset attribution/source page:
https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset
The mirror is only a retrieval endpoint; keep attribution to the original dataset publisher and review the dataset terms before redistribution.

## Prepare data
```bash
python prepare_data.py
``
In Power BI Desktop, use `PowerQuery/TransformData.pq` after updating its local file path. Name the loaded table `Employees`. Measures in `measures.dax` use the original IBM field names.

## Analysis
- Headcount and attrition rate
- Attrition by department and job role
- Overtime, tenure, income and satisfaction patterns
- Work-life balance and employee profile

## Important limitations
The source has no hire/exit dates, so do not invent monthly attrition trends or forecasts. Income fields have no documented currency symbol; display them as numeric units. This dataset is fictional and must not be used for real employment decisions.

## Report status
The repository contains the source download script, Power Query, DAX and report plan. A finished `.pbix` and verified screenshots are **not included yet**.
