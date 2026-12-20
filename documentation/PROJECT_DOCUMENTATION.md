Traffic Accident Analytics – India

1. Project Overview

The Traffic Accident Analytics project focuses on analysing road accident data across Indian states and union territories. The objective is to understand the distribution of accidents, injuries and deaths, and compare road safety indicators across different regions.

The project uses SQL for data analysis and Power BI to create an interactive dashboard.

2. Project Objectives

- Analyse total road accidents, injuries and deaths.
- Compare accident statistics across states.
- Identify states with higher accident, injury and death counts.
- Calculate injury and fatality rates.
- Present findings through an interactive Power BI dashboard.

3. Dataset Description

The dataset is based on MoRTH-related Indian road accident data.

It contains 31 state/UT records and the following columns:

Column| Description
State| State or union territory name
Total_Accidents| Total reported road accidents
Total_Injured| Total reported injured persons
Total_Deaths| Total reported deaths

4. Tools and Technologies

- Google Sheets – Data cleaning
- MySQL – Data storage and SQL analysis
- MySQL Workbench – Query execution
- Power BI – Interactive dashboard development
- DAX – Calculated measures and rates

5. Data Cleaning

The dataset was cleaned using Google Sheets.

The cleaning process included:

- Checking for missing values.
- Checking for duplicate state records.
- Standardising state names.
- Reviewing column names and data formats.
- Preparing the cleaned CSV for MySQL import.

The final dataset contained 31 records.

6. SQL Analysis

The cleaned dataset was imported into a MySQL database named "traffic_accident_db".

The table used was "road_accidents".

SQL techniques included:

- SELECT and aggregate functions.
- GROUP BY and ORDER BY.
- CASE statements.
- Subqueries.
- Window functions.
- RANK().
- NULL and duplicate checks.

A total of 15 SQL analysis queries were created.

7. Key Metrics

Fatality Rate

Deaths per 100 reported accidents.

Fatality Rate = (Total Deaths / Total Accidents) × 100

Injury Rate

Injured persons per 100 reported accidents.

Injury Rate = (Total Injured / Total Accidents) × 100

These are accident-based ratios, not population-based risk measures.

8. Power BI Dashboard

The interactive dashboard contains three pages.

Page 1 – National Overview

- Total Accidents
- Total Deaths
- Total Injured
- State-wise Road Accident Comparison

Page 2 – State-wise Analysis

- State-wise Deaths Comparison
- State-wise Injuries Comparison

Page 3 – Road Safety Analysis

- Overall Fatality Rate
- Overall Injury Rate
- State-wise Injury Rate Comparison
- State-wise Fatality Rate Comparison

A State dropdown slicer is available across all three pages. The slicers are synchronised to support consistent filtering.

9. Project Limitations

- The analysis is based on state-level aggregated data.
- The dataset does not provide road-level or time-based accident details.
- The calculated rates are descriptive ratios and should not be interpreted as individual risk probabilities.

10. Conclusion

This project demonstrates the use of data cleaning, SQL querying and Power BI visualisation to analyse road accident statistics across India.

The interactive dashboard makes it easier to compare accident patterns, injuries, deaths and safety indicators across states and union territories.