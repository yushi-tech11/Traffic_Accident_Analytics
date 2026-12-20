CREATE DATABASE traffic_accident_db;
USE traffic_accident_db;

CREATE TABLE road_accidents (
    State VARCHAR(100),
    Total_Accidents INT,
    Total_Injured INT,
    Total_Deaths INT
);

SELECT
    SUM(Total_Accidents) AS Total_Accidents,
    SUM(Total_Injured) AS Total_Injured,
    SUM(Total_Deaths) AS Total_Deaths
FROM road_accidents;

SELECT
    State,
    Total_Accidents
FROM road_accidents
ORDER BY Total_Accidents DESC;

SELECT
    State,
    Total_Accidents
FROM road_accidents
ORDER BY Total_Accidents DESC
LIMIT 5;

SELECT
    State,
    Total_Injured
FROM road_accidents
ORDER BY Total_Injured DESC
LIMIT 5;

SELECT
    State,
    Total_Deaths
FROM road_accidents
ORDER BY Total_Deaths DESC
LIMIT 5;

SELECT
    State,
    Total_Accidents,
    Total_Deaths,
    ROUND(
        (Total_Deaths * 100.0) / NULLIF(Total_Accidents, 0),
        2
    ) AS Fatality_Rate_Percent
FROM road_accidents
ORDER BY Fatality_Rate_Percent DESC;

SELECT
    State,
    Total_Accidents,
    Total_Injured,
    ROUND(
        (Total_Injured * 100.0) / NULLIF(Total_Accidents, 0),
        2
    ) AS Injury_Rate_Percent
FROM road_accidents
ORDER BY Injury_Rate_Percent DESC;

SELECT
    SUM(Total_Accidents) AS Total_Accidents,
    SUM(Total_Injured) AS Total_Injured,
    SUM(Total_Deaths) AS Total_Deaths,
    ROUND(
        SUM(Total_Injured) * 100.0 /
        NULLIF(SUM(Total_Accidents), 0), 2
    ) AS Overall_Injury_Ratio,
    ROUND(
        SUM(Total_Deaths) * 100.0 /
        NULLIF(SUM(Total_Accidents), 0), 2
    ) AS Overall_Fatality_Ratio
FROM road_accidents;

SELECT
    State,
    Total_Accidents,
    CASE
        WHEN Total_Accidents >= (
            SELECT AVG(Total_Accidents)
            FROM road_accidents
        ) THEN 'Above Average'
        ELSE 'Below Average'
    END AS Accident_Category
FROM road_accidents
ORDER BY Total_Accidents DESC;

SELECT
    State,
    Total_Accidents,
    ROUND(
        Total_Accidents * 100.0 /
        NULLIF(SUM(Total_Accidents) OVER (), 0),
        2
    ) AS Accident_Share_Percent
FROM road_accidents
ORDER BY Accident_Share_Percent DESC;

SELECT
    State,
    Total_Accidents,
    ROUND(
        Total_Accidents * 100.0 /
        NULLIF(SUM(Total_Accidents) OVER (), 0),
        2
    ) AS Accident_Share_Percent
FROM road_accidents
ORDER BY Accident_Share_Percent DESC;

SELECT
    State,
    Total_Accidents,
    Total_Injured,
    Total_Deaths,
    ROUND(Total_Injured * 1.0 /
        NULLIF(Total_Accidents, 0), 2) AS Injuries_Per_Accident,
    ROUND(Total_Deaths * 1.0 /
        NULLIF(Total_Accidents, 0), 2) AS Deaths_Per_Accident
FROM road_accidents
ORDER BY Total_Accidents DESC;

SELECT
    COUNT(*) AS Total_Rows,
    SUM(State IS NULL OR State = '') AS Missing_States,
    SUM(Total_Accidents IS NULL) AS Missing_Accidents,
    SUM(Total_Injured IS NULL) AS Missing_Injuries,
    SUM(Total_Deaths IS NULL) AS Missing_Deaths
FROM road_accidents;

SELECT
    State,
    COUNT(*) AS Duplicate_Count
FROM road_accidents
GROUP BY State
HAVING COUNT(*) > 1;

SELECT
    State,
    Total_Accidents,
    Total_Injured,
    Total_Deaths,
    (Total_Injured + Total_Deaths) AS Total_Casualties
FROM road_accidents
ORDER BY Total_Casualties DESC
LIMIT 10;
