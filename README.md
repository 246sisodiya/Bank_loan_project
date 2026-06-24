# Bank Loan Analytics Dashboard

## Project Overview

This project presents an end-to-end Bank Loan Analytics solution developed using Python, PostgreSQL, and Power BI. The objective of the project is to analyze loan application data, evaluate portfolio performance, identify lending trends, assess credit risk, and generate actionable business insights through interactive dashboards and data-driven reporting.

The project covers the complete analytics workflow including data cleaning, transformation, exploratory data analysis (EDA), SQL-based business analysis, KPI development, and interactive dashboard creation.

---

## Business Problem

Financial institutions process thousands of loan applications and transactions. Monitoring loan performance, borrower behavior, repayment trends, and portfolio risk is critical for informed lending decisions.

This project aims to answer key business questions such as:

* How many loan applications were received?
* What is the total funded amount and received amount?
* What percentage of loans are performing versus non-performing?
* Which states, purposes, and borrower segments receive the highest funding?
* How do loan applications and funded amounts change over time?
* Which borrower characteristics are associated with higher risk?

---

## Dataset Information

The dataset contains loan-level information including:

* Loan ID
* Member ID
* Loan Amount
* Total Payment
* Interest Rate
* Installment Amount
* Loan Status
* Grade and Sub Grade
* Purpose
* Employment Length
* Home Ownership
* Annual Income
* Debt-to-Income Ratio (DTI)
* State Information
* Application Type
* Loan Term
* Issue Date
* Last Payment Date
* Last Credit Pull Date

Total Records Analyzed: **38,576**

---

## Technology Stack

### Python

Used for:

* Data Cleaning
* Data Transformation
* Exploratory Data Analysis
* Trend Analysis
* Data Aggregation
* Feature Engineering
* Data Visualization

Libraries Used:

* Pandas
* NumPy
* Matplotlib
* Seaborn

### PostgreSQL

Used for:

* Data Storage
* Business Query Development
* KPI Computation
* Portfolio Analysis
* Risk Analysis
* Aggregation and Reporting

### Power BI

Used for:

* Dashboard Development
* KPI Monitoring
* Interactive Reporting
* Business Intelligence Visualization
* Data Storytelling

---

## Data Preparation

The following preprocessing steps were performed:

* Data type correction
* Date format conversion
* Missing value handling
* Data validation
* Data aggregation
* Feature creation
* Monthly trend calculations
* Business KPI generation

---

## Key Performance Indicators (KPIs)

### Loan Application Metrics

* Total Loan Applications
* Month-to-Date (MTD) Loan Applications
* Previous Month-to-Date (PMTD) Loan Applications
* Month-over-Month (MoM) Growth

### Funding Metrics

* Total Funded Amount
* MTD Funded Amount
* PMTD Funded Amount
* MoM Funded Amount Growth

### Recovery Metrics

* Total Amount Received
* MTD Amount Received
* PMTD Amount Received
* MoM Recovery Growth

### Risk Metrics

* Average Interest Rate
* Average Debt-to-Income Ratio (DTI)
* Good Loan Percentage
* Bad Loan Percentage

---

## Loan Performance Analysis

### Good Loans

Loans classified as:

* Fully Paid
* Current

Metrics Analyzed:

* Good Loan Applications
* Good Loan Funded Amount
* Good Loan Received Amount
* Good Loan Percentage

### Bad Loans

Loans classified as:

* Charged Off

Metrics Analyzed:

* Bad Loan Applications
* Bad Loan Funded Amount
* Bad Loan Received Amount
* Bad Loan Percentage

---

## Exploratory Data Analysis (Python)

The following analyses were performed:

### Monthly Trends

* Monthly Loan Applications
* Monthly Funded Amount
* Monthly Received Amount

### Borrower Analysis

* Home Ownership Analysis
* Employment Length Analysis
* Annual Income Analysis
* DTI Analysis

### Loan Characteristics

* Grade Analysis
* Sub Grade Analysis
* Loan Term Analysis
* Purpose Analysis

### Geographic Analysis

* State-wise Loan Applications
* State-wise Funded Amount
* State-wise Portfolio Distribution

### Loan Status Analysis

* Current Loans
* Fully Paid Loans
* Charged Off Loans

---

## PostgreSQL Business Analysis

Business queries were developed to calculate:

### Portfolio Metrics

* Total Loan Applications
* Total Funded Amount
* Total Amount Received

### Time-Based Metrics

* MTD Metrics
* PMTD Metrics
* MoM Growth Metrics

### Risk Metrics

* Good Loan Percentage
* Bad Loan Percentage
* Loan Status Performance

### Segmentation Analysis

* State Analysis
* Purpose Analysis
* Home Ownership Analysis
* Employment Length Analysis
* Loan Term Analysis

---

## Power BI Dashboard

### Summary Dashboard

Provides executive-level KPIs including:

* Total Loan Applications
* Total Funded Amount
* Total Received Amount
* Average Interest Rate
* Average DTI
* Good Loan Metrics
* Bad Loan Metrics
* Loan Status Summary

### Overview Dashboard

Provides trend and segmentation analysis:

* Monthly Loan Applications
* Monthly Funded Amount
* Monthly Received Amount
* State Analysis
* Purpose Analysis
* Home Ownership Analysis
* Employment Length Analysis
* Loan Term Analysis

### Details Dashboard

Provides transaction-level insights including:

* Loan ID
* Purpose
* Home Ownership
* Grade
* Sub Grade
* Issue Date
* Funded Amount
* Interest Rate
* Installment Amount
* Total Received Amount

---

## Business Insights Generated

* Identified trends in loan applications and funding activities.
* Evaluated portfolio performance through funded and recovered amounts.
* Measured performing and non-performing loan proportions.
* Analyzed borrower characteristics and loan purposes.
* Assessed lending patterns across states and borrower segments.
* Developed a centralized dashboard for monitoring portfolio performance and risk.

---

## Project Structure

```text
Bank-Loan-Analytics
│
├── Data
│   └── financial_loan.csv
│
├── Python
│   └── Loan_Analysis.ipynb
│
├── SQL
│   └── PostgreSQL_Queries.sql
│
├── PowerBI
│   └── Bank_Loan_Dashboard.pbix
│
├── Dashboard_Screenshots
│   ├── Summary.png
│   ├── Overview.png
│   └── Details.png
│
└── README.md
```

---

## Skills Demonstrated

* Data Cleaning
* Exploratory Data Analysis (EDA)
* Data Transformation
* SQL Query Development
* PostgreSQL
* Business Intelligence
* Dashboard Development
* KPI Design
* Data Visualization
* Risk Analysis
* Financial Analytics
* Power BI
* Python Programming
* Business Reporting

---

## Conclusion

This project demonstrates a complete data analytics workflow from raw loan data to actionable business insights. By integrating Python, PostgreSQL, and Power BI, the solution provides a comprehensive view of loan portfolio performance, borrower behavior, and lending risk, enabling data-driven decision-making in the banking and financial services domain.
