
# Credit Card Financial & Customer Analytics

## Project Overview

An end-to-end financial analytics project using Microsoft SQL Server, Power BI, Power Query, and DAX to analyze credit card spending, financial performance, and customer behavior.

The project combines financial and demographic data to identify spending patterns, high-value customer segments, revenue contribution, and business growth opportunities.

---

## Business Objectives

- Monitor credit card financial performance using key business metrics.
- Analyze weekly and quarterly spending trends.
- Identify high-performing credit card categories.
- Understand customer behavior across age, gender, income, occupation, and region.
- Evaluate credit card activation, utilization, and delinquency rates.
- Identify opportunities for customer retention and targeted marketing.

---

## Tech Stack

| Technology | Application |
|---|---|
| MS SQL Server | Database creation, data integration, and analysis |
| SQL | Joins, CTEs, views, aggregations, and window functions |
| Power Query | Data transformation and preparation |
| Power BI | Interactive dashboards and visualization |
| DAX | KPI measures and calculated columns |
| CSV | Original and incremental datasets |

---

## Dataset Description

The dataset consists of two primary tables containing customer demographics and credit card financial information, along with two incremental datasets.

| Dataset | Records | Description |
|---|---:|---|
| Customer Data | 10,108 | Customer demographic information |
| Credit Card Data | 10,108 | Financial and spending information |
| Incremental Customer Data | 185 | Additional customer records |
| Incremental Credit Card Data | 185 | Additional financial records |

After combining the original and incremental datasets, the database contains 10,293 customer records representing 667,234 aggregated credit card transactions.

### Customer Data

- Customer ID
- Age and gender
- Income and occupation
- Education and marital status
- State and number of dependents
- Customer satisfaction score

### Credit Card Data

- Card category
- Credit limit
- Transaction amount and count
- Annual fees and interest earned
- Credit utilization ratio
- Payment mode and expenditure category
- Activation and delinquency status

The transaction count represents aggregated customer-level transaction volumes rather than individual transaction rows.

---

## Project Workflow

1. Data collection from CSV files.
2. Database and table creation in SQL Server.
3. Data validation and column standardization.
4. Integration of original and incremental datasets.
5. SQL-based exploratory and financial analysis.
6. Customer and financial data modelling.
7. KPI development using DAX.
8. Interactive dashboard development using Power BI.
9. Business insight generation.

---

## Data Cleaning and Transformation

- Checked missing values and duplicate customer IDs.
- Standardized inconsistent column names across datasets.
- Assigned appropriate data types to financial and demographic attributes.
- Combined original and incremental data.
- Created age and income groups for customer segmentation.
- Validated transaction counts and financial totals.
- Used primary and foreign keys to maintain referential integrity.

---

## Data Modelling

The customer and credit card tables are connected using `Client_Num` as the common identifier.

| Table | Key |
|---|---|
| Customer | Client_Num (Primary Key) |
| Credit Card | Client_Num (Primary and Foreign Key) |

The supplied dataset contains one record per customer in each table, supporting a one-to-one relationship.

This relationship enables financial metrics to be analyzed across customer demographics and geographical segments.

---

## SQL Analysis

The SQL scripts cover the following business analyses:

- Total customers, spending, transaction count, and financial income.
- Card category-wise spending and financial contribution.
- Weekly and quarterly performance trends.
- Week-on-week growth using the LAG window function.
- Customer segmentation by age, income, gender, and occupation.
- Spending analysis across expenditure categories and payment modes.
- Top five states by spending.
- Credit utilization, activation, and delinquency analysis.
- Spending concentration among the top 20% of customers.

### SQL Concepts Used

- DDL and DML
- Primary and Foreign Keys
- INNER JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- CASE WHEN
- Common Table Expressions (CTEs)
- Window Functions
- Views
- Conditional Aggregation

---

## Key Performance Indicators

| KPI | Description |
|---|---|
| Total Customers | Number of distinct customers |
| Total Transactions | Sum of aggregated transaction counts |
| Total Spending | Total credit card transaction amount |
| Interest Earned | Interest income from credit card accounts |
| Annual Fees | Credit card membership fees |
| Average Transaction Value | Total spending divided by transaction count |
| Activation Rate | Percentage of accounts activated |
| Delinquency Rate | Percentage of delinquent accounts |
| Credit Utilization | Proportion of available credit utilized |
| Customer Satisfaction | Average customer satisfaction score |

---

## Power BI Dashboards

### 1. Credit Card Transaction Dashboard

The transaction dashboard focuses on financial performance and credit card usage patterns.

Key features:

- Financial KPI cards
- Quarterly performance trends
- Transaction count and amount
- Performance by credit card category
- Expenditure category analysis
- Payment mode analysis
- Interactive filters for quarter, week, card category, and income group

[View Transaction Dashboard]([dashboards/transaction_analysis_dashboard.pdf](https://github.com/rishabhshukla192/CreditCardSpend-CustomerAnalysisDashboard/blob/main/Dashboard./CC_Transactions_Dashboard.png))

### 2. Credit Card Customer Dashboard

The customer dashboard focuses on demographic segmentation and customer behavior.

Key features:

- Weekly financial performance
- Age and gender-based segmentation
- Income and occupation-wise analysis
- Geographical performance across top states
- Education and marital status analysis
- Customer satisfaction score
- Interactive slicers and cross-filtering

[View Customer Dashboard]([dashboards/customer_insights_dashboard.pdf](https://github.com/rishabhshukla192/CreditCardSpend-CustomerAnalysisDashboard/blob/main/Dashboard./CC_Customer_Dashboard.png))

---

## Key Business Insights

### Original Dataset

- The dataset represents approximately 656K credit card transactions across 10,108 customers.
- Total recorded customer spending was approximately 44.52 million.
- Blue credit cards accounted for approximately 83% of total spending.
- Bills were the largest expenditure category by the dashboard's reported combined financial value.
- Business professionals contributed the highest reported combined financial value among occupational segments.
- Texas, New York, and California were among the leading geographical markets.

### Incremental Data Analysis

| KPI | Original Data | Updated Data |
|---|---:|---:|
| Customers | 10,108 | 10,293 |
| Transactions | 655,651 | 667,234 |
| Total Spending | 44,522,013 | 45,533,021 |
| Interest Earned | 7,843,382.23 | 7,982,479.81 |
| Annual Fees | 2,950,015 | 3,001,510 |
| Fees + Interest | 10,793,397.23 | 10,983,989.81 |

The incremental dataset adds 185 customers and 11,583 transactions, demonstrating how additional records can be incorporated into the analytical database.

---

## Business Recommendations

- Focus customer engagement campaigns on high-performing credit card segments.
- Introduce personalized rewards based on expenditure patterns.
- Explore suitable card upgrade opportunities for eligible customers.
- Improve activation rates through customer onboarding campaigns.
- Monitor delinquency and credit utilization to support risk management.
- Use demographic segmentation to develop targeted marketing strategies.

---

## Repository Structure

    Credit-Card-Financial-Analytics/
    |
    |-- data/
    |   |-- customer_data.csv
    |   |-- customer_data_incremental.csv
    |   |-- credit_card_data.csv
    |   |-- credit_card_data_incremental.csv
    |
    |-- dashboards/
    |   |-- credit_card_analytics.pbix
    |   |-- customer_insights_dashboard.pdf
    |   |-- transaction_analysis_dashboard.pdf
    |
    |-- sql/
    |   |-- database_setup.sql
    |   |-- financial_analysis.sql
    |
    |-- README.md

---

## How to Run the Project

### Step 1: Database Setup

- Install Microsoft SQL Server and SQL Server Management Studio (SSMS).
- Connect to the SQL Server instance.
- Open and execute `sql/database_setup.sql`.
- The script creates the CreditCardAnalytics database and imports the supplied data.
- All records are embedded in the script, so separate CSV imports are not required.

### Step 2: SQL Analysis

- Open `sql/financial_analysis.sql`.
- Execute the analytical queries.
- Explore financial metrics, customer segments, spending trends, and account risk indicators.

### Step 3: Power BI Dashboard

- Install Microsoft Power BI Desktop.
- Open `dashboards/credit_card_analytics.pbix`.
- Explore the existing customer and transaction dashboards.
- Update the data source settings if required.
- To use the updated SQL database, configure the SQL Server connection and refresh the data model.

---

## Limitations

- The dataset contains aggregated financial records rather than individual transaction-level records.
- The existing dashboard exports represent the original dataset, while the SQL analysis includes incremental records.
- The original dashboard labels spending, annual fees, and interest combined as revenue. Customer spending is not actual bank revenue; the SQL analysis reports spending separately from fees and interest.
- Complete profitability cannot be calculated without operating costs, funding costs, rewards, and credit losses.

---

## Future Improvements

- Automated database refresh and reporting.
- Customer churn prediction.
- Credit risk classification.
- Advanced customer segmentation using clustering.
- Spending trend forecasting.
- Dynamic monitoring of customer activation and delinquency.

---

## Learning Outcomes

This project demonstrates practical knowledge of:

- Relational database management
- Financial and customer analytics
- Data cleaning and transformation
- Advanced SQL querying
- Power BI data modelling
- DAX and KPI development
- Interactive business reporting
- Data-driven decision-making

---

## Acknowledgements

The original dataset and Power BI dashboard implementation were referenced from:

[Credit Card Financial Dashboard - Sam25752](https://github.com/Sam25752/Credit_card_financial_dashboard)

The SQL implementation extends the analysis through database creation, incremental data integration, financial metric validation, and additional analytical queries.

---

## Author

**Rishabh Shukla**

Indian Institute of Technology (Indian School of Mines), Dhanbad

[GitHub Profile](https://github.com/rishabhshukla192)
