-- Credit Card Financial Analytics | SQL Server (T-SQL)
-- Run database_setup.sql first. All queries are read-only except the reusable view.
-- Source_Batch = 'original' reproduces the original reporting scope;
-- remove that filter (default below) to include the incremental update.
-- Spending is NOT bank revenue. Fees + interest are a partial income proxy.
-- The original dashboard's combined spending + fees + interest is shown separately.



USE CreditCardAnalytics;
GO
CREATE OR ALTER VIEW dbo.v_credit_card_analysis AS
SELECT cc.*, c.Customer_Age, c.Gender, c.Dependent_Count, c.Education_Level,
       c.Marital_Status, c.state_cd, c.Customer_Job, c.Income, c.Cust_Satisfaction_Score,
       CASE WHEN c.Customer_Age < 30 THEN '20-29'
            WHEN c.Customer_Age < 40 THEN '30-39'
            WHEN c.Customer_Age < 50 THEN '40-49'
            WHEN c.Customer_Age < 60 THEN '50-59' ELSE '60+' END AS Age_Group,
       -- Illustrative income thresholds; verify against original PBIX definitions.
       CASE WHEN c.Income < 35000 THEN 'Low' WHEN c.Income < 70000 THEN 'Medium'
            ELSE 'High' END AS Income_Group,
       cc.Annual_Fees + cc.Interest_Earned AS Fee_Interest_Income,
       cc.Total_Trans_Amt + cc.Annual_Fees + cc.Interest_Earned AS Dashboard_Combined_Value
FROM dbo.credit_card cc JOIN dbo.customer c ON cc.Client_Num = c.Client_Num;
GO
-- 1. Data validation and incremental update reconciliation
SELECT Source_Batch, COUNT(*) AS Records, COUNT(DISTINCT Client_Num) AS Customers,
       SUM(Total_Trans_Ct) AS Transactions, SUM(Total_Trans_Amt) AS Spending,
       MIN(Week_Start_Date) AS First_Week, MAX(Week_Start_Date) AS Last_Week
FROM dbo.v_credit_card_analysis GROUP BY Source_Batch;

-- 2. KPI summary
SELECT 
    COUNT(DISTINCT Client_Num) AS Customers,
    SUM(Total_Trans_Ct) AS Transactions,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Interest_Earned) AS Interest,
    SUM(Annual_Fees) AS Fees,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income,
    SUM(Dashboard_Combined_Value) AS Dashboard_Combined_Value,
    ROUND(SUM(Total_Trans_Amt) / NULLIF(SUM(Total_Trans_Ct), 0),
            2) AS Average_Transaction_Value,
    ROUND(AVG(CAST(Activation_30_Days AS DECIMAL (10 , 4 ))) * 100,
            2) AS Activation_Pct,
    ROUND(AVG(CAST(Delinquent_Acc AS DECIMAL (10 , 4 ))) * 100,
            2) AS Delinquency_Pct,
    ROUND(AVG(Avg_Utilization_Ratio) * 100, 2) AS Avg_Utilization_Pct,
    ROUND(AVG(CAST(Cust_Satisfaction_Score AS DECIMAL (10 , 2 ))),
            2) AS Avg_Satisfaction
FROM
    dbo.v_credit_card_analysis;

-- 3. Card performance and spending share
WITH cards AS (
 SELECT Card_Category, COUNT(*) AS Customers, SUM(Total_Trans_Ct) AS Transactions,
        SUM(Total_Trans_Amt) AS Spending, SUM(Fee_Interest_Income) AS Fee_Interest_Income,
        AVG(CAST(Delinquent_Acc AS DECIMAL(10,4)))*100 AS Delinquency_Pct
 FROM dbo.v_credit_card_analysis GROUP BY Card_Category
)
SELECT *, ROUND(100.0*Spending/NULLIF(SUM(Spending) OVER(),0),2) AS Spending_Share_Pct
FROM cards ORDER BY Spending DESC;

-- 4. Quarterly trend (week assignment follows source data)
SELECT 
    current_year,
    Qtr,
    SUM(Total_Trans_Ct) AS Transactions,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income
FROM
    dbo.v_credit_card_analysis
GROUP BY current_year , Qtr
ORDER BY current_year , Qtr;

-- 5. Week-on-week growth in recorded spending (not necessarily transaction-event dates)
WITH weekly AS (
 SELECT Week_Start_Date, SUM(Total_Trans_Amt) AS Spending
 FROM dbo.v_credit_card_analysis GROUP BY Week_Start_Date
), prior AS (
 SELECT *, LAG(Spending) OVER (ORDER BY Week_Start_Date) AS Previous_Week_Spending,
           LAG(Week_Start_Date) OVER (ORDER BY Week_Start_Date) AS Previous_Week
 FROM weekly
)
SELECT Week_Start_Date, Spending, Previous_Week_Spending,
       CASE WHEN DATEDIFF(day,Previous_Week,Week_Start_Date)=7
       THEN ROUND(100.0*(Spending-Previous_Week_Spending)/NULLIF(Previous_Week_Spending,0),2) END AS WoW_Pct
FROM prior ORDER BY Week_Start_Date;

-- 6. Expenditure category and payment mode (account-level labels, not individual purchases)
SELECT 
    Expenditure_Type,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Total_Trans_Ct) AS Transactions
FROM
    dbo.v_credit_card_analysis
GROUP BY Expenditure_Type
ORDER BY Spending DESC;
SELECT 
    Payment_Mode,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Total_Trans_Ct) AS Transactions
FROM
    dbo.v_credit_card_analysis
GROUP BY Payment_Mode
ORDER BY Spending DESC;

-- 7. Customer demographic segments
SELECT 
    Age_Group,
    Gender,
    COUNT(*) AS Customers,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income
FROM
    dbo.v_credit_card_analysis
GROUP BY Age_Group , Gender
ORDER BY Spending DESC;
SELECT 
    Income_Group,
    COUNT(*) AS Customers,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income
FROM
    dbo.v_credit_card_analysis
GROUP BY Income_Group
ORDER BY Spending DESC;
SELECT 
    Customer_Job,
    COUNT(*) AS Customers,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income
FROM
    dbo.v_credit_card_analysis
GROUP BY Customer_Job
ORDER BY Spending DESC;
SELECT 
    Education_Level,
    Marital_Status,
    COUNT(*) AS Customers,
    SUM(Total_Trans_Amt) AS Spending
FROM
    dbo.v_credit_card_analysis
GROUP BY Education_Level , Marital_Status
ORDER BY Spending DESC;

-- 8. Top five states by spending
SELECT 
    TOP(5) state_cd,
    COUNT(*) AS Customers,
    SUM(Total_Trans_Amt) AS Spending,
    SUM(Fee_Interest_Income) AS Fee_Interest_Income
FROM
    dbo.v_credit_card_analysis
GROUP BY state_cd
ORDER BY Spending DESC , state_cd;

-- 9. Account risk and activation by card category
SELECT 
    Card_Category,
    COUNT(*) AS Accounts,
    ROUND(AVG(CAST(Activation_30_Days AS DECIMAL (10 , 4 ))) * 100,
            2) AS Activation_Pct,
    ROUND(AVG(CAST(Delinquent_Acc AS DECIMAL (10 , 4 ))) * 100,
            2) AS Delinquency_Pct,
    ROUND(AVG(Avg_Utilization_Ratio) * 100, 2) AS Avg_Utilization_Pct,
    SUM(Customer_Acq_Cost) AS Acquisition_Cost
FROM
    dbo.v_credit_card_analysis
GROUP BY Card_Category
ORDER BY Delinquency_Pct DESC;

-- 10. Spending concentration: top 20% of customers by recorded spending
WITH ranked AS (
 SELECT Client_Num, Total_Trans_Amt,
        ROW_NUMBER() OVER(ORDER BY Total_Trans_Amt DESC,Client_Num) AS RN,
        COUNT(*) OVER() AS N
 FROM dbo.v_credit_card_analysis
)
SELECT SUM(CASE WHEN RN<=CEILING(N*0.20) THEN 1 ELSE 0 END) AS Top_Customers,
       ROUND(100.0*SUM(CASE WHEN RN<=CEILING(N*0.20) THEN Total_Trans_Amt ELSE 0 END)
             /NULLIF(SUM(Total_Trans_Amt),0),2) AS Top_20_Pct_Spending_Share
FROM ranked;
