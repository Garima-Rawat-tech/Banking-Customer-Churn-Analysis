CREATE DATABASE Banking_Churn_Analysis;
use Banking_Churn_Analysis;
select count(*) as Total_Customers from bank_churn;
select * from bank_churn limit 10;

-- Churn Percentage
SELECT COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,
    
    SUM(CASE
        WHEN Attrition_Flag = 'Existing Customer'
        THEN 1 ELSE 0
    END) AS Existing_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate_Percentage FROM bank_churn;

-- Churn By Gender
SELECT Gender, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate FROM bank_churn GROUP BY Gender;

--  Churn By Education Level
SELECT Education_Level, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate FROM bank_churn GROUP BY Education_Level ORDER BY Churn_Rate DESC;

--  Churn By Marital Status
SELECT Marital_Status, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Marital_Status ORDER BY Churn_Rate DESC;

--  Churn By Income Category
SELECT Income_Category, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Income_Category ORDER BY Churn_Rate DESC;

--  Churn By Card Category
SELECT Card_Category, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Card_Category ORDER BY Churn_Rate DESC;

--  Churn By Age Group
SELECT Age_Group, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Age_Group ORDER BY Churn_Rate DESC;

--  Churn By Total Relationship Count
SELECT Total_Relationship_Count, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Total_Relationship_Count ORDER BY Total_Relationship_Count;

--  Churn By Months Inactive
SELECT Months_Inactive_12_mon, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Months_Inactive_12_mon ORDER BY Months_Inactive_12_mon;

--  Churn By Contacts Count
SELECT Contacts_Count_12_mon, COUNT(*) AS Total_Customers,
    SUM(CASE
        WHEN Attrition_Flag = 'Attrited Customer'
        THEN 1 ELSE 0
    END) AS Attrited_Customers,

    ROUND(
        SUM(CASE
            WHEN Attrition_Flag = 'Attrited Customer'
            THEN 1 ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Contacts_Count_12_mon ORDER BY Contacts_Count_12_mon;

-- Compare average transaction count between customer groups
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Trans_Ct), 2) AS Avg_Transaction_Count,
    MIN(Total_Trans_Ct) AS Min_Transaction_Count,
    MAX(Total_Trans_Ct) AS Max_Transaction_Count
FROM bank_churn GROUP BY Attrition_Flag;

-- Compare average transaction amount
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Trans_Amt), 2) AS Avg_Transaction_Amount,
    MIN(Total_Trans_Amt) AS Min_Transaction_Amount,
    MAX(Total_Trans_Amt) AS Max_Transaction_Amount
FROM bank_churn GROUP BY Attrition_Flag;

-- Compare average credit limit
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Credit_Limit), 2) AS Avg_Credit_Limit,
    MIN(Credit_Limit) AS Min_Credit_Limit,
    MAX(Credit_Limit) AS Max_Credit_Limit
FROM bank_churn GROUP BY Attrition_Flag;

-- Compare average utilization ratio
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Avg_Utilization_Ratio), 3) AS Avg_Utilization_Ratio,
    ROUND(MIN(Avg_Utilization_Ratio), 3) AS Min_Utilization_Ratio,
    ROUND(MAX(Avg_Utilization_Ratio), 3) AS Max_Utilization_Ratio
FROM bank_churn GROUP BY Attrition_Flag;

-- Compare average months on book
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Months_on_book), 2) AS Avg_Months_on_Book,
    MIN(Months_on_book) AS Min_Months_on_Book,
    MAX(Months_on_book) AS Max_Months_on_Book
FROM bank_churn GROUP BY Attrition_Flag;

-- Average Revolving Balance Analysis
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Revolving_Bal), 2) AS Avg_Revolving_Balance,
    MIN(Total_Revolving_Bal) AS Min_Revolving_Balance,
    MAX(Total_Revolving_Bal) AS Max_Revolving_Balance
FROM bank_churn GROUP BY Attrition_Flag;

-- Transaction Amount Change Analysis
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Amt_Chng_Q4_Q1), 3) AS Avg_Amount_Change,
    MIN(Total_Amt_Chng_Q4_Q1) AS Min_Amount_Change,
    MAX(Total_Amt_Chng_Q4_Q1) AS Max_Amount_Change
FROM bank_churn GROUP BY Attrition_Flag;

-- Transaction Count Change Analysis
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Total_Ct_Chng_Q4_Q1), 3) AS Avg_Transaction_Count_Change,
    MIN(Total_Ct_Chng_Q4_Q1) AS Min_Count_Change,
    MAX(Total_Ct_Chng_Q4_Q1) AS Max_Count_Change
FROM bank_churn GROUP BY Attrition_Flag;

-- Customer Risk Segment Analysis
SELECT
    CASE
        WHEN Total_Relationship_Count <= 2
             AND Total_Trans_Ct < 50
            THEN 'High Risk Segment'
        WHEN Total_Relationship_Count <= 2
            THEN 'Low Relationship Segment'
        WHEN Total_Trans_Ct < 50
            THEN 'Low Transaction Segment'
        ELSE 'Other Customers'
    END AS Customer_Segment,

    COUNT(*) AS Total_Customers,

    SUM(
        CASE
            WHEN Attrition_Flag = 'Attrited Customer' THEN 1
            ELSE 0
        END
    ) AS Attrited_Customers,

    ROUND(
        SUM(
            CASE
                WHEN Attrition_Flag = 'Attrited Customer' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*), 2
    ) AS Churn_Rate
FROM bank_churn GROUP BY Customer_Segment ORDER BY Churn_Rate DESC;

-- Final Customer Summary
SELECT
    Attrition_Flag,
    COUNT(*) AS Total_Customers,
    ROUND(AVG(Customer_Age), 2) AS Avg_Age,
    ROUND(AVG(Total_Relationship_Count), 2) AS Avg_Relationships,
    ROUND(AVG(Total_Trans_Ct), 2) AS Avg_Transaction_Count,
    ROUND(AVG(Total_Trans_Amt), 2) AS Avg_Transaction_Amount,
    ROUND(AVG(Credit_Limit), 2) AS Avg_Credit_Limit,
    ROUND(AVG(Avg_Utilization_Ratio) * 100, 2) AS Avg_Utilization_Percent
FROM bank_churn GROUP BY Attrition_Flag;


