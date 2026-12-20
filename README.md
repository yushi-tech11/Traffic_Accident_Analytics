# Traffic_Accident_Analytics
India Traffic Accident Analysis using SQL and Power BI 

## Power BI Dashboard
[Download Power BI Dashboard (.pbix)](https://github.com/yushi-tech11/Traffic_Accident_Analytics/blob/main/dashboard/Traffic_Accident_Analytics.pbix)

Project Overview

An end-to-end data analytics project focused on analysing road accident statistics across Indian states and union territories using SQL and Power BI.

Objectives

- Analyse road accidents, injuries and deaths across states.
- Identify states with higher accident counts.
- Compare injury and fatality rates.
- Build an interactive dashboard for exploring road safety statistics.

Tools & Technologies

- Google Sheets
- MySQL
- MySQL Workbench
- Power BI
- DAX
- SQL

Dataset

The project uses MoRTH-related road accident data containing 31 state and union territory records.

Columns:

- State
- Total_Accidents
- Total_Injured
- Total_Deaths

Data Cleaning

- Checked missing values and duplicates.
- Standardised state names.
- Reviewed column names and data formats.
- Prepared the cleaned CSV for MySQL import.

SQL Analysis

Created 15 SQL queries using:

- Aggregate functions
- GROUP BY and ORDER BY
- CASE statements
- Subqueries
- RANK()
- Window functions
- NULL and duplicate checks

Power BI Dashboard 

The interactive Power BI dashboard consists of three pages:

1. National Overview

- KPI cards displaying Total Accidents, Total Injured and Total Deaths.
- India map showing state-wise accident distribution.
- Top 5 and Bottom 5 states by road accident share using donut charts.
- State-wise road accident comparison.
- Interactive state slicer.

2. State-wise Analysis

- State-wise comparison of road accident deaths.
- State-wise comparison of road accident injuries.
- Interactive state filtering.

3. Road Safety Analysis

- Overall Fatality Rate and Injury Rate KPI cards.
- State-wise Injury Rate comparison.
- State-wise Fatality Rate comparison.
- Interactive state filtering.


The dashboard includes synchronised State dropdown slicers across all three pages.

Key Metrics

Injury Rate

(Total Injured / Total Accidents) × 100

Fatality Rate

(Total Deaths / Total Accidents) × 100

Project Limitations

- Analysis is based on aggregated state-level data.
- Road-level and time-based accident information is not included.
- Rates are descriptive ratios, not individual risk probabilities.

Conclusion

This project demonstrates practical skills in data cleaning, SQL analysis, DAX calculations and interactive Power BI dashboard development to explore road accident patterns across India.

Project Structure

- "data/" – Cleaned dataset
- "sql/" – SQL analysis queries
- "dashboard/" – Power BI report
- "documentation/" – Project documentation
- "README.md" – Project overview

Dashboard Screenshots

1. National Overview

![National Overview](dashboard/screenshots/National_Overview.png)

2. State-wise Analysis

![State-wise Analysis](dashboard/screenshots/State_wise_Analysis.png)

3. Road Safety Analysis

![Road Safety Analysis](dashboard/screenshots/Road_Safety_Analysis.png)

👩‍💻 Author

Ayushi

GitHub: "yushi-tech11" (https://github.com/yushi-tech11)

Built as a hands-on data analytics project using SQL, MySQL, and Power BI. 

