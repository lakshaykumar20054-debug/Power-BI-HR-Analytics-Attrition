# HR Analytics & Employee Attrition

**Tool:** Power BI  
**Project type:** POWER BI DASHBOARD

## Overview
Explore workforce size, attrition rate, department trends, tenure, job satisfaction and employee demographics.

## Dataset
- File: `hr_employee_data.csv`
- Records: 30 illustrative sample rows
- Fields: `Employee_ID`, `Department`, `Age`, `Gender`, `Job_Role`, `Years_At_Company`, `Monthly_Income`, `Attrition`, `Job_Satisfaction`

> The dataset is synthetic and created for learning and portfolio demonstration. It does not contain real personal, employee, financial-account or patient records.

## Suggested workflow
1. Import the CSV into Power BI.
2. Check data types, missing values and duplicate records.
3. Create summary measures and group-level comparisons.
4. Explore trends, categories and outliers.
5. Build a clear dashboard or analytical report.
6. Write business observations and practical recommendations supported by the data.

## Preview
Open [the project page](index.html) to view the responsive HTML/CSS project overview.

## Repository structure
- `hr_employee_data.csv` — sample dataset
- `index.html` — project overview page
- `styles.css` — responsive dark-theme styling
- Additional analysis guide or scripts are included where applicable.

## Author
Lakshay Kumar · [GitHub](https://github.com/lakshaykumar20054-debug) · [Portfolio](https://lakshaykumar20054-debug.github.io/)


## Power Query setup
A reusable Power Query M script is included at [PowerQuery/TransformData.pq](PowerQuery/TransformData.pq). In Power BI Desktop, choose **Home → New Source → Blank Query → Advanced Editor**, paste the script, and select **Done**. The query reads the sample CSV from this public GitHub repository and applies basic text cleanup and data types. Refresh requires an internet connection.

## Report file status
This repository contains the sample data, reusable query, and project guidance. The HTML/CSS page is a portfolio preview, not an interactive Power BI report. A native PBIX report still needs to be assembled and saved in Power BI Desktop using the included assets.
