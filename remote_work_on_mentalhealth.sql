-- PROJECT: Impact of Remote Work on Employee Mental Health, Wellbeing and Productivity
-- DATABASE: remote_work_on_mentalhealth
-- TABLE: remotework
-- PURPOSE: Data inspection, quality checks, descriptive analysis and comparisons.
-- Note: Query titles are comments. They do not affect query execution.

-- 01. DATA PREVIEW — View the first 10 employee records
SELECT TOP 10 *
FROM remotework;



-- 02. DATASET SIZE — Count the total number of employees
SELECT COUNT(*) AS Total_Employees
FROM remotework;



-- 03. MISSING VALUES — Check for NULL mental health condition values
SELECT COUNT(*) AS Missing_Mental_Health
FROM remotework
WHERE Mental_Health_Condition IS NULL;



-- 04. MISSING VALUES — Check for NULL physical activity values
SELECT COUNT(*) AS Missing_Physical_Activity
FROM remotework
WHERE Physical_Activity IS NULL;



-- 05. DATA QUALITY — Check NULL and blank values in key columns
SELECT
    SUM(CASE
        WHEN Mental_Health_Condition IS NULL THEN 1
        ELSE 0
    END) AS Mental_Health_NULL,

    SUM(CASE
        WHEN LTRIM(RTRIM(Mental_Health_Condition)) = '' THEN 1
        ELSE 0
    END) AS Mental_Health_Blanks,

    SUM(CASE
        WHEN Physical_Activity IS NULL THEN 1
        ELSE 0
    END) AS Physical_Activity_NULL,

    SUM(CASE
        WHEN LTRIM(RTRIM(Physical_Activity)) = '' THEN 1
        ELSE 0
    END) AS Physical_Activity_Blanks

FROM remotework;



-- 06. CATEGORY INSPECTION — Review sample mental health and physical activity values
SELECT TOP 20
    Employee_ID,
    Mental_Health_Condition,
    Physical_Activity
FROM remotework;



-- 07. CATEGORY VALIDATION — Compare NULL, blank and 'None' mental health values
SELECT
    COUNT(*) AS Total_Records,

    SUM(CASE
        WHEN Mental_Health_Condition IS NULL THEN 1
        ELSE 0
    END) AS Mental_Health_NULL,

    SUM(CASE
        WHEN LTRIM(RTRIM(Mental_Health_Condition)) = '' THEN 1
        ELSE 0
    END) AS Mental_Health_Blank,

    SUM(CASE
        WHEN Mental_Health_Condition = 'None' THEN 1
        ELSE 0
    END) AS Mental_Health_None

FROM remotework;



-- 08. CATEGORY VALIDATION — Count 'None' values in physical activity
SELECT COUNT(*) AS Physical_Activity
FROM remotework
WHERE Physical_Activity = 'None';


-- 09. DUPLICATE CHECK — Identify duplicate employee IDs
SELECT
    Employee_ID,
    COUNT(*) AS ID_Count
FROM remotework
GROUP BY Employee_ID
HAVING COUNT(*) > 1;


-- 10. DATA QUALITY — Check for missing employee IDs
SELECT COUNT(*) AS Missing_Employee_IDs
FROM remotework
WHERE Employee_ID IS NULL;


-- 11. DATA COMPLETENESS — Count recorded demographic and employment fields
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(Employee_ID) AS Employee_ID_Recorded,
    COUNT(Age) AS Age_Recorded,
    COUNT(Gender) AS Gender_Recorded,
    COUNT(Job_Role) AS Job_Role_Recorded,
    COUNT(Industry) AS Industry_Recorded
FROM remotework;



-- 12. DATA COMPLETENESS — Count recorded work arrangement and work-life balance fields
SELECT
    COUNT(Years_of_Experience) AS Experience_Recorded,
    COUNT(Work_Location) AS Work_Location_Recorded,
    COUNT(Hours_Worked_Per_Week) AS Hours_Recorded,
    COUNT(Number_of_Virtual_Meetings) AS Meetings_Recorded,
    COUNT(Work_Life_Balance_Rating) AS Work_Life_Balance_Recorded
FROM remotework;



-- 13. DATA COMPLETENESS — Count recorded wellbeing and productivity fields
SELECT
    COUNT(Stress_Level) AS Stress_Recorded,
    COUNT(Mental_Health_Condition) AS Mental_Health_Recorded,
    COUNT(Access_to_Mental_Health_Resources) AS Resources_Recorded,
    COUNT(Productivity_Change) AS Productivity_Recorded,
    COUNT(Social_Isolation_Rating) AS Social_Isolation_Recorded
FROM remotework;



-- 14. DATA COMPLETENESS — Count recorded satisfaction, support and lifestyle fields
SELECT
    COUNT(Satisfaction_with_Remote_Work) AS Satisfaction_Recorded,
    COUNT(Company_Support_for_Remote_Work) AS Company_Support_Recorded,
    COUNT(Physical_Activity) AS Physical_Activity_Recorded,
    COUNT(Sleep_Quality) AS Sleep_Quality_Recorded,
    COUNT(Region) AS Region_Recorded
FROM remotework;



-- 15. DATA QUALITY — Check blank demographic and employment categories
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(Gender)) = '' THEN 1 ELSE 0 END) AS Empty_Gender,
    SUM(CASE WHEN LTRIM(RTRIM(Job_Role)) = '' THEN 1 ELSE 0 END) AS Empty_Job_Role,
    SUM(CASE WHEN LTRIM(RTRIM(Industry)) = '' THEN 1 ELSE 0 END) AS Empty_Industry,
    SUM(CASE WHEN LTRIM(RTRIM(Work_Location)) = '' THEN 1 ELSE 0 END) AS Empty_Work_Location
FROM remotework;




-- 16. DATA QUALITY — Check blank wellbeing and employee outcome categories
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(Stress_Level)) = '' THEN 1 ELSE 0 END) AS Empty_Stress,
    SUM(CASE WHEN LTRIM(RTRIM(Mental_Health_Condition)) = '' THEN 1 ELSE 0 END) AS Empty_Mental_Health,
    SUM(CASE WHEN LTRIM(RTRIM(Access_to_Mental_Health_Resources)) = '' THEN 1 ELSE 0 END) AS Empty_Resources,
    SUM(CASE WHEN LTRIM(RTRIM(Productivity_Change)) = '' THEN 1 ELSE 0 END) AS Empty_Productivity,
    SUM(CASE WHEN LTRIM(RTRIM(Region)) = '' THEN 1 ELSE 0 END) AS Empty_Region
FROM remotework;



-- 17. DATA QUALITY — Check blank values across additional text columns
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(Employee_ID)) = '' THEN 1 ELSE 0 END) AS Empty_Employee_ID,
    SUM(CASE WHEN LTRIM(RTRIM(Gender)) = '' THEN 1 ELSE 0 END) AS Empty_Gender,
    SUM(CASE WHEN LTRIM(RTRIM(Job_Role)) = '' THEN 1 ELSE 0 END) AS Empty_Job_Role,
    SUM(CASE WHEN LTRIM(RTRIM(Industry)) = '' THEN 1 ELSE 0 END) AS Empty_Industry,
    SUM(CASE WHEN LTRIM(RTRIM(Work_Location)) = '' THEN 1 ELSE 0 END) AS Empty_Work_Location,
    SUM(CASE WHEN LTRIM(RTRIM(Stress_Level)) = '' THEN 1 ELSE 0 END) AS Empty_Stress_Level,
    SUM(CASE WHEN LTRIM(RTRIM(Mental_Health_Condition)) = '' THEN 1 ELSE 0 END) AS Empty_Mental_Health,
    SUM(CASE WHEN LTRIM(RTRIM(Access_to_Mental_Health_Resources)) = '' THEN 1 ELSE 0 END) AS Empty_Resources,
    SUM(CASE WHEN LTRIM(RTRIM(Productivity_Change)) = '' THEN 1 ELSE 0 END) AS Empty_Productivity,
    SUM(CASE WHEN LTRIM(RTRIM(Region)) = '' THEN 1 ELSE 0 END) AS Empty_Region,
    SUM(CASE WHEN LTRIM(RTRIM(Physical_Activity)) = '' THEN 1 ELSE 0 END) AS Empty_Physical_Activity,
    SUM(CASE WHEN LTRIM(RTRIM(Sleep_Quality)) = '' THEN 1 ELSE 0 END) AS Empty_Sleep_Quality,
    SUM(CASE WHEN LTRIM(RTRIM(Satisfaction_with_Remote_Work)) = '' THEN 1 ELSE 0 END) AS Empty_Satisfaction,
    SUM(CASE WHEN LTRIM(RTRIM(Company_Support_for_Remote_Work)) = '' THEN 1 ELSE 0 END) AS Empty_Company_Support
FROM remotework;




-- 18. CATEGORY VALIDATION — Check 'None' categories across selected columns
SELECT
    SUM(CASE WHEN Mental_Health_Condition = 'None' THEN 1 ELSE 0 END) AS Mental_Health_None,
    SUM(CASE WHEN Physical_Activity = 'None' THEN 1 ELSE 0 END) AS Physical_Activity_None,
    SUM(CASE WHEN Sleep_Quality = 'None' THEN 1 ELSE 0 END) AS Sleep_Quality_None,
    SUM(CASE WHEN Stress_Level = 'None' THEN 1 ELSE 0 END) AS Stress_Level_None,
    SUM(CASE WHEN Work_Location = 'None' THEN 1 ELSE 0 END) AS Work_Location_None
FROM remotework;


-- 19. DESCRIPTIVE ANALYSIS — Count employees by mental health condition
SELECT
    Mental_Health_Condition,
    COUNT(*) AS Number_of_Employees
FROM remotework
GROUP BY Mental_Health_Condition
ORDER BY Number_of_Employees DESC;


-- 20. CATEGORY VALIDATION — Count 'None' mental health condition values
SELECT COUNT(*) AS Mental_Health_None
FROM remotework
WHERE Mental_Health_Condition = 'None';


-- 21. DESCRIPTIVE ANALYSIS — Count employees by physical activity level
SELECT
    Physical_Activity,
    COUNT(*) AS Number_of_Employees
FROM remotework
GROUP BY Physical_Activity
ORDER BY Number_of_Employees DESC;


-- 22. DESCRIPTIVE ANALYSIS — Count sleep quality and stress level categories
SELECT 'Sleep_Quality' AS Column_Name,
       Sleep_Quality AS Category,
       COUNT(*) AS Employee_Count
FROM remotework
GROUP BY Sleep_Quality

UNION ALL

SELECT 'Stress_Level',
       Stress_Level,
       COUNT(*)
FROM remotework
GROUP BY Stress_Level

ORDER BY Column_Name, Employee_Count DESC;




-- 23. DESCRIPTIVE ANALYSIS — Summarize employee categories across demographic and work-related fields
SELECT 'Gender' AS Column_Name, Gender AS Category, COUNT(*) AS Total
FROM remotework
GROUP BY Gender

UNION ALL

SELECT 'Job_Role', Job_Role, COUNT(*)
FROM remotework
GROUP BY Job_Role

UNION ALL

SELECT 'Industry', Industry, COUNT(*)
FROM remotework
GROUP BY Industry

UNION ALL

SELECT 'Work_Location', Work_Location, COUNT(*)
FROM remotework
GROUP BY Work_Location

UNION ALL

SELECT 'Productivity_Change', Productivity_Change, COUNT(*)
FROM remotework
GROUP BY Productivity_Change

UNION ALL

SELECT 'Region', Region, COUNT(*)
FROM remotework
GROUP BY Region

ORDER BY Column_Name, Total DESC;


-- 24. DESCRIPTIVE STATISTICS — Calculate minimum, maximum and average employee age
SELECT
    MIN(Age) AS Minimum_Age,
    MAX(Age) AS Maximum_Age,
    AVG(CAST(Age AS FLOAT)) AS Average_Age,
    COUNT(Age) AS Recorded_Ages
FROM remotework;



-- 25. DESCRIPTIVE STATISTICS — Calculate minimum, maximum and average years of experience
SELECT
    MIN(CAST(Years_of_Experience AS FLOAT)) AS Minimum_Experience,
    MAX(CAST(Years_of_Experience AS FLOAT)) AS Maximum_Experience,
    AVG(CAST(Years_of_Experience AS FLOAT)) AS Average_Experience,
    COUNT(Years_of_Experience) AS Recorded_Experience
FROM remotework;


-- 26. DATA VALIDATION — Identify records where years of experience exceed age
SELECT
    Employee_ID,
    Age,
    Years_of_Experience
FROM remotework
WHERE CAST(Years_of_Experience AS FLOAT) > CAST(Age AS FLOAT);



-- 27. DATA VALIDATION — Count records where years of experience exceed age
SELECT
    COUNT(*) AS Inconsistent_Records
FROM remotework
WHERE CAST(Years_of_Experience AS FLOAT) >
      CAST(Age AS FLOAT);



-- 28. DATA VALIDATION — Examine the age and experience differences in flagged records
      SELECT
    Employee_ID,
    Age,
    Years_of_Experience,
    CAST(Age AS FLOAT) - CAST(Years_of_Experience AS FLOAT)
        AS Age_Experience_Difference
FROM remotework
WHERE CAST(Years_of_Experience AS FLOAT) >
      CAST(Age AS FLOAT)
ORDER BY Age_Experience_Difference ASC;



-- 29. DATA VALIDATION — Count records by age-experience difference
SELECT
    CAST(Age AS FLOAT) - CAST(Years_of_Experience AS FLOAT)
        AS Age_Experience_Difference,
    COUNT(*) AS Number_of_Employees
FROM remotework
WHERE CAST(Years_of_Experience AS FLOAT) >
      CAST(Age AS FLOAT)
GROUP BY
    CAST(Age AS FLOAT) - CAST(Years_of_Experience AS FLOAT)
ORDER BY Age_Experience_Difference;



-- 30. RANGE CHECKS — Review minimum and maximum values for numeric columns
SELECT
    MIN(Age) AS Min_Age,
    MAX(Age) AS Max_Age,
    MIN(Years_of_Experience) AS Min_Experience,
    MAX(Years_of_Experience) AS Max_Experience,
    MIN(Hours_Worked_Per_Week) AS Min_Hours,
    MAX(Hours_Worked_Per_Week) AS Max_Hours,
    MIN(Number_of_Virtual_Meetings) AS Min_Meetings,
    MAX(Number_of_Virtual_Meetings) AS Max_Meetings,
    MIN(Work_Life_Balance_Rating) AS Min_WLB,
    MAX(Work_Life_Balance_Rating) AS Max_WLB,
    MIN(Social_Isolation_Rating) AS Min_Isolation,
    MAX(Social_Isolation_Rating) AS Max_Isolation
FROM remotework;


-- 31. RATING DISTRIBUTION — Count work-life balance rating responses
SELECT
    Work_Life_Balance_Rating,
    COUNT(*) AS Number_of_Employees
FROM remotework
GROUP BY Work_Life_Balance_Rating
ORDER BY Work_Life_Balance_Rating;

-- 32. RATING DISTRIBUTION — Count social isolation rating responses
SELECT
    Social_Isolation_Rating,
    COUNT(*) AS Number_of_Employees
FROM remotework
GROUP BY Social_Isolation_Rating
ORDER BY Social_Isolation_Rating;




-- 33. DATA VALIDATION — Check for decimal values in selected numeric columns
SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Age <> FLOOR(Age) THEN 1 ELSE 0 END) AS Decimal_Ages,
    SUM(CASE WHEN Years_of_Experience <> FLOOR(Years_of_Experience) THEN 1 ELSE 0 END) AS Decimal_Experience,
    SUM(CASE WHEN Hours_Worked_Per_Week <> FLOOR(Hours_Worked_Per_Week) THEN 1 ELSE 0 END) AS Decimal_Working_Hours,
    SUM(CASE WHEN Number_of_Virtual_Meetings <> FLOOR(Number_of_Virtual_Meetings) THEN 1 ELSE 0 END) AS Decimal_Meetings
FROM remotework;



-- 34. WORK LOCATION AND MENTAL HEALTH — Count employees by work location and condition
SELECT
    Work_Location,
    Mental_Health_Condition,
    COUNT(*) AS Employee_Count
FROM remotework
GROUP BY
    Work_Location,
    Mental_Health_Condition
ORDER BY
    Work_Location,
    Mental_Health_Condition;




-- 35. WORK LOCATION AND MENTAL HEALTH — Calculate condition percentages within each work arrangement
    SELECT
    Work_Location,
    Mental_Health_Condition,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Work_Location)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Work_Location,
    Mental_Health_Condition
ORDER BY
    Work_Location,
    Mental_Health_Condition;


-- 36. WORK LOCATION AND PRODUCTIVITY — Compare productivity change across work arrangements
    SELECT
    Work_Location,
    Productivity_Change,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Work_Location)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Work_Location,
    Productivity_Change
ORDER BY
    Work_Location,
    Productivity_Change;



-- 37. WORK LOCATION AND STRESS — Compare stress levels across work arrangements
    SELECT
    Work_Location,
    Stress_Level,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Work_Location)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Work_Location,
    Stress_Level
ORDER BY
    Work_Location,
    Stress_Level;


-- 38. WORK LOCATION AND WORK-LIFE BALANCE — Compare rating distributions by work arrangement
    SELECT
    Work_Location,
    Work_Life_Balance_Rating,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Work_Location)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Work_Location,
    Work_Life_Balance_Rating
ORDER BY
    Work_Location,
    Work_Life_Balance_Rating;


-- 39. WORK LOCATION AND WORK-LIFE BALANCE — Calculate average ratings by work arrangement
    SELECT
    Work_Location,
    AVG(CAST(Work_Life_Balance_Rating AS FLOAT)) AS Average_Rating
FROM remotework
GROUP BY Work_Location
ORDER BY Average_Rating DESC;




-- 40. WORK LOCATION AND SOCIAL ISOLATION — Compare rating distributions by work arrangement
SELECT
    Work_Location,
    Social_Isolation_Rating,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY Work_Location)
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Work_Location,
    Social_Isolation_Rating
ORDER BY
    Work_Location,
    Social_Isolation_Rating;




-- 41. WORK LOCATION AND SOCIAL ISOLATION — Calculate average ratings by work arrangement
    SELECT
    Work_Location,
    AVG(CAST(Social_Isolation_Rating AS FLOAT)) AS Average_Isolation_Rating
FROM remotework
GROUP BY Work_Location
ORDER BY Average_Isolation_Rating DESC;


-- 42. VIRTUAL MEETINGS AND STRESS — Count stress levels by exact meeting frequency
SELECT
    Number_of_Virtual_Meetings,
    Stress_Level,
    COUNT(*) AS Employee_Count
FROM remotework
GROUP BY
    Number_of_Virtual_Meetings,
    Stress_Level
ORDER BY
    Number_of_Virtual_Meetings,
    Stress_Level;



-- 43. VIRTUAL MEETINGS AND STRESS — Compare stress percentages across grouped meeting frequencies
    SELECT
    CASE
        WHEN Number_of_Virtual_Meetings BETWEEN 0 AND 5
            THEN 'Low'
        WHEN Number_of_Virtual_Meetings BETWEEN 6 AND 10
            THEN 'Moderate'
        ELSE 'High'
    END AS Meeting_Frequency,

    Stress_Level,
    COUNT(*) AS Employee_Count,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY
                CASE
                    WHEN Number_of_Virtual_Meetings BETWEEN 0 AND 5
                        THEN 'Low'
                    WHEN Number_of_Virtual_Meetings BETWEEN 6 AND 10
                        THEN 'Moderate'
                    ELSE 'High'
                END
        )
        AS DECIMAL(5,2)
    ) AS Percentage

FROM remotework
GROUP BY
    CASE
        WHEN Number_of_Virtual_Meetings BETWEEN 0 AND 5
            THEN 'Low'
        WHEN Number_of_Virtual_Meetings BETWEEN 6 AND 10
            THEN 'Moderate'
        ELSE 'High'
    END,
    Stress_Level
ORDER BY
    Meeting_Frequency,
    Stress_Level;


-- 44. COMPANY SUPPORT AND PRODUCTIVITY — Compare productivity percentages by support rating
    SELECT
    Company_Support_for_Remote_Work,
    Productivity_Change,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Company_Support_for_Remote_Work
        )
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Company_Support_for_Remote_Work,
    Productivity_Change
ORDER BY
    Company_Support_for_Remote_Work,
    Productivity_Change;


-- 45. SLEEP QUALITY AND STRESS — Compare stress percentages by sleep quality
    SELECT
    Sleep_Quality,
    Stress_Level,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Sleep_Quality
        )
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Sleep_Quality,
    Stress_Level
ORDER BY
    Sleep_Quality,
    Stress_Level;



-- 46. MENTAL HEALTH RESOURCES AND CONDITIONS — Compare condition percentages by resource access
    SELECT
    Access_to_Mental_Health_Resources,
    Mental_Health_Condition,
    COUNT(*) AS Employee_Count,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (
            PARTITION BY Access_to_Mental_Health_Resources
        )
        AS DECIMAL(5,2)
    ) AS Percentage
FROM remotework
GROUP BY
    Access_to_Mental_Health_Resources,
    Mental_Health_Condition
ORDER BY
    Access_to_Mental_Health_Resources,
    Mental_Health_Condition;
