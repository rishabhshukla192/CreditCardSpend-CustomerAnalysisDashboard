
# Credit Card Spend & Customer Analytics

 

## Project Overview

An end-to-end financial analytics project leveraging **Microsoft SQL Server, Power BI, Power Query, and DAX** to analyze credit card spending, customer behavior, and financial performance.

The project integrates financial and demographic datasets to identify high-value customer segments, spending patterns, geographical trends, and business growth opportunities.

The extended analysis covers **10,293 customers and 667K+ aggregated credit card transactions**.

---

## Key Findings

- **667,234 transactions** representing 45.53 million in total customer spending after incremental data integration.
- **10.98 million** in combined annual fees and interest income.
- **Blue credit cards** accounted for approximately 83% of spending in the original dataset.
- **Bills** emerged as the leading expenditure category by the dashboard's combined financial metric.
- **Business professionals** contributed the highest combined financial value among occupational segments.
- **Texas, New York, and California** emerged as leading geographical markets.

---

## Dashboard Previews

### 1. Credit Card Transaction Dashboard

![Transaction Dashboard](Dashboard./CC_Transactions_Dashboard.png)

**Key features:**

- Financial KPI cards and transaction volumes.
- Quarterly performance and spending trends.
- Card category-wise financial performance.
- Expenditure and payment mode analysis.
- Interactive filters and cross-filtering.

### 2. Credit Card Customer Dashboard

![Customer Dashboard](Dashboard./CC_Customer_Dashboard.png)

**Key features:**

- Weekly financial performance trends.
- Customer segmentation by age, gender, and income.
- Occupation and geographical analysis.
- Education and marital status analysis.
- Customer satisfaction monitoring.

> The dashboard previews represent the original dataset. The extended SQL analysis incorporates additional customer and financial records.

---

## Business Objectives

- Monitor credit card spending and financial performance.
- Identify high-performing card categories and customer segments.
- Understand spending behavior across demographics and regions.
- Evaluate activation, credit utilization, and delinquency rates.
- Identify customer engagement and targeted marketing opportunities.

---

## Tech Stack

| Technology | Purpose |
|---|---|
| MS SQL Server | Database management and data integration |
| SQL | Data validation, transformation, and business analysis |
| Power Query | Data preparation and transformation |
| Power BI | Interactive dashboards and business reporting |
| DAX | Dynamic KPIs and calculated columns |

---

## Dataset Description

The dataset consists of customer demographic information and aggregated credit card financial records, along with incremental datasets.

| Dataset | Records | Description |
|---|---:|---|
| Customer Data | 10,108 | Customer demographic information |
| Credit Card Data | 10,108 | Financial and spending information |
| Incremental Customer Data | 185 | Additional customer records |
| Incremental Credit Card Data | 185 | Additional financial records |

### Customer Attributes

Customer ID, age, gender, income, occupation, education, marital status, geographical region, dependents, and customer satisfaction score.

### Financial Attributes

Card category, credit limit, transaction amount, transaction count, annual fees, interest earned, utilization ratio, expenditure category, payment mode, activation status, and delinquency status.

**Data granularity:** Each financial record contains aggregated customer-level transaction information rather than individual transaction-level records.

---

## Project Architecture

```mermaid
flowchart TD
    A[Original CSV Datasets] --> C[MS SQL Server]
    B[Incremental CSV Datasets] --> C
    C --> D[Data Validation and Transformation]
    D --> E[Relational Database]
    E --> F[SQL Business Analysis]
    E -. Proposed Data Connection .-> G[Power Query]
    G --> H[Power BI Data Model]
    H --> I[DAX Measures and KPIs]
    I --> J[Transaction Dashboard]
    I --> K[Customer Dashboard]
    F --> L[Business Insights]
    J --> L
    K --> L
```

---

## Data Preparation

The extended SQL implementation includes:

- Missing value and duplicate checks.
- Standardization of inconsistent column names.
- Appropriate data type assignments.
- Integration of original and incremental records.
- Financial metric validation.
- Customer segmentation based on demographic attributes.
- Primary and foreign key constraints for data integrity.

---

## Data Modelling

The customer and credit card datasets are related through `Client_Num`.

```mermaid
erDiagram
    CUSTOMER ||--|| CREDIT_CARD : Client_Num

    CUSTOMER {
        int Client_Num PK
        int Customer_Age
        string Gender
        decimal Income
        string Customer_Job
        string State
    }

    CREDIT_CARD {
        int Client_Num PK,FK
        string Card_Category
        decimal Credit_Limit
        decimal Total_Trans_Amt
        int Total_Trans_Ct
        decimal Interest_Earned
        decimal Annual_Fees
    }
```

The one-to-one relationship is supported by the supplied dataset, which contains one record per customer in each table.

This structure enables financial metrics to be analyzed across demographic and geographical segments.

---

## SQL Analysis

The SQL implementation extends the dashboard analysis through the following business questions:

| Business Question | Analytical Approach |
|---|---|
| What is the overall financial performance? | KPI aggregation |
| Which card categories generate the most spending? | Grouping and ranking |
| How does performance change over time? | Weekly and quarterly analysis |
| What is the week-on-week growth rate? | LAG window function |
| Which customer segments contribute the most? | Joins and segmentation |
| Which states generate the highest spending? | Geographical ranking |
| What are the activation and delinquency rates? | Conditional aggregation |
| How concentrated is customer spending? | Customer ranking and CTEs |

### SQL Concepts

`JOIN` · `GROUP BY` · `CASE WHEN` · `CTE` · `LAG()` · `Window Functions` · `Views` · `Primary Keys` · `Foreign Keys` · `Aggregate Functions`

---

## Key Performance Indicators

| KPI | Calculation |
|---|---|
| Total Customers | Distinct customer IDs |
| Total Transactions | Sum of aggregated transaction counts |
| Total Spending | Sum of transaction amounts |
| Financial Income | Annual fees + interest earned |
| Average Transaction Value | Total spending / transaction count |
| Activation Rate | Activated accounts / total accounts |
| Delinquency Rate | Delinquent accounts / total accounts |
| Credit Utilization | Revolving balance / credit limit |
| Customer Satisfaction | Average satisfaction score |

### Illustrative DAX Measures

```dax
Total Spending =
SUM(credit_card[Total_Trans_Amt])
```

```dax
Total Transactions =
SUM(credit_card[Total_Trans_Ct])
```

```dax
Financial Income =
SUM(credit_card[Annual_Fees]) +
SUM(credit_card[Interest_Earned])
```

```dax
Average Transaction Value =
DIVIDE(
    [Total Spending],
    [Total Transactions],
    0
)
```

```dax
Delinquency Rate =
DIVIDE(
    SUM(credit_card[Delinquent_Acc]),
    COUNTROWS(credit_card),
    0
)
```

These measures illustrate the recommended KPI definitions using standardized column names.

---

## Incremental Data Analysis

| Performance Metric | Original Dataset | Updated Dataset |
|---|---:|---:|
| Customers | 10,108 | 10,293 |
| Transactions | 655,651 | 667,234 |
| Total Spending | 44,522,013 | 45,533,021 |
| Interest Earned | 7,843,382.23 | 7,982,479.81 |
| Annual Fees | 2,950,015 | 3,001,510 |
| Financial Income | 10,793,397.23 | 10,983,989.81 |

### Incremental Impact

- Customers increased by approximately **1.83%**.
- Transaction volume increased by approximately **1.77%**.
- Total recorded spending increased by approximately **2.27%**.
- Combined fee and interest income increased by approximately **1.77%**.

The incremental dataset demonstrates how additional records can be incorporated into an existing analytical database.

These percentages represent changes in dataset coverage, not necessarily organic business growth.

---

## Business Recommendations

| Observation | Recommended Action |
|---|---|
| High spending concentration in Blue cards | Strengthen engagement and explore suitable card upgrades |
| Bills are a leading expenditure category | Explore bill-payment rewards and merchant partnerships |
| Geographical concentration | Develop region-specific marketing campaigns |
| Differences in customer spending behavior | Introduce personalized offers and loyalty programs |
| Activation and delinquency indicators | Improve onboarding and monitor repayment risk |

---

## Repository Structure

```text
CreditCardSpend-CustomerAnalysisDashboard/
│
├── Data/
│   ├── Original customer dataset
│   ├── Original credit card dataset
│   ├── Incremental customer dataset
│   └── Incremental credit card dataset
│
├── Dashboard./
│   ├── Power BI report (.pbix)
│   ├── CC_Customer_Dashboard.png
│   └── CC_Transactions_Dashboard.png
│
├── SQL/
│   ├── database_setup.sql
│   └── financial_analysis.sql
│
└── README.md
```

---

## Getting Started

### Prerequisites

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Microsoft Power BI Desktop

### 1. Clone the Repository

```bash
git clone https://github.com/rishabhshukla192/CreditCardSpend-CustomerAnalysisDashboard.git
```

### 2. Configure the Database

- Open SQL Server Management Studio.
- Connect to your SQL Server instance.
- Execute `SQL/database_setup.sql`.

The setup script contains the supplied records and is designed to create the database, tables, relationships, and integrated datasets.

### 3. Execute SQL Analysis

Open and execute `SQL/financial_analysis.sql` to explore financial KPIs, customer segmentation, spending trends, and account risk indicators.

### 4. Explore the Power BI Dashboard

- Open the `.pbix` file from the `Dashboard.` folder.
- Explore both interactive dashboard pages.
- Configure the SQL Server data connection if required.
- Validate table relationships and column mappings before refreshing with the updated dataset.

---

## Limitations

- The data contains aggregated financial records rather than individual transactions.
- The dashboard previews represent the original dataset, whereas the extended SQL analysis includes incremental records.
- The original dashboard combines transaction amounts, fees, and interest under its revenue metric. Customer spending is not bank revenue, so the SQL analysis separates spending from fee and interest income.
- Complete profitability cannot be calculated without operating costs, funding costs, rewards, and credit losses.
- The extended SQL scripts and refreshed Power BI connection require validation in a live SQL Server environment.

---

## Future Scope

- Automated ETL and scheduled dashboard refresh.
- Customer churn prediction using machine learning.
- RFM-based customer segmentation.
- Credit risk classification.
- Spending forecasting using time-series models.
- Advanced customer lifetime value analysis.

---

## Acknowledgements

The original datasets and Power BI dashboards were referenced from the [Credit Card Financial Dashboard](https://github.com/Sam25752/Credit_card_financial_dashboard) project.

The extended implementation includes SQL database design, incremental data integration, financial metric validation, and additional analytical queries.

---

## Author

**Rishabh Shukla**

Indian Institute of Technology (Indian School of Mines), Dhanbad

[GitHub](https://github.com/rishabhshukla192)
