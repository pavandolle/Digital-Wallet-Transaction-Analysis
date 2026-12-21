# 💳 Digital Wallet Transaction Analysis

### Digital Wallet & Transaction Analysis using SQL and Power BI | Data Cleaning, Transaction Insights, KPI Analysis, and Interactive Dashboard.
## 📌 Project Overview

This project focuses on analyzing digital wallet transaction data to understand transaction performance, payment trends, customer behaviour, and merchant performance.

The analysis was performed on 5,000 transaction records using MySQL and Power BI to identify business patterns, monitor key performance indicators (KPIs), and generate meaningful insights for business decision-making.

The main objective is to understand how digital wallet transactions perform and identify areas where payment operations and business performance can be improved.

---

## 🎯 Business Objectives

- Analyze overall digital wallet transaction performance.
- Monitor successful, failed, and pending transactions.
- Identify the most frequently used payment methods.
- Analyze merchant-wise transaction performance.
- Understand customer transaction behaviour.
- Identify daily, monthly, and hourly transaction trends.
- Monitor important business KPIs.
- Provide actionable insights through an interactive dashboard.

---

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Data exploration and SQL-based analysis |
| Microsoft Excel | Dataset inspection and analysis |
| Power BI | Interactive dashboard and visualization |
| Power Query | Data transformation and preparation |

---

## 📂 Dataset Information

The dataset contains 5,000 digital wallet transaction records.

**Dataset Details:**

- Total Records: 5,000
- Total Columns: 17
- Date Range: 19 August 2023 – 18 August 2024
- Data Type: Digital Wallet Transaction Data

### Important Dataset Columns

| Column | Description |
|---|---|
| transaction_id | Unique transaction identifier |
| user_id | Customer identifier |
| transaction_date | Date of transaction |
| transaction_time | Time of transaction |
| product_category | Transaction category |
| merchant_name | Merchant name |
| product_amount | Transaction amount |
| transaction_fee | Transaction fee |
| cashback | Cashback received |
| loyalty_points | Loyalty points earned |
| payment_method | Payment method used |
| transaction_status | Successful, Failed, or Pending |
| device_type | Device used |
| location | Transaction location |

---

## 🔄 Project Workflow

The project follows these analytical steps:

1. Data Understanding
2. Data Exploration
3. Data Quality Checking
4. SQL-Based Data Analysis
5. Business Question Analysis
6. KPI Identification
7. Power BI Dashboard Development
8. Business Insights and Recommendations

---

## 🔍 Step 1: Data Understanding

Initially, the dataset was explored to understand its structure and identify the available information.

The dataset contains transaction details related to customers, merchants, payment methods, transaction amounts, dates, and transaction statuses.

**Activities performed:**

- Examined dataset structure and column names.
- Identified important business attributes.
- Checked the date range.
- Reviewed transaction categories and payment methods.
- Understood the available transaction information.

---

## 🧹 Step 2: Data Quality Checking

Performed data quality checks using SQL.

**Checks performed:**

- Checked missing values across columns.
- Identified duplicate transaction IDs.
- Examined transaction date ranges.
- Verified transaction records.
- Checked transaction status consistency.

These checks help establish the reliability of the dataset before performing business analysis.

---

## 🗄️ Step 3: SQL-Based Data Analysis

Used MySQL to perform analytical queries and answer important business questions.

### SQL Concepts Used

- SELECT and WHERE
- GROUP BY and ORDER BY
- Aggregate Functions (SUM, COUNT, AVG, MIN, MAX)
- CASE WHEN
- ROUND
- DATE_FORMAT
- DAYNAME and DAYOFWEEK
- HOUR
- Subqueries and conditional aggregation

### Business Questions Analyzed

**1. Overall Transaction Performance**
- What is the total number of transactions?
- What is the total transaction amount?
- What is the average transaction value?
- What are the minimum and maximum transaction amounts?

**2. Transaction Status Analysis**
- How many transactions were successful?
- How many transactions failed?
- How many transactions are pending?
- What is the overall transaction success rate?
- What is the transaction failure rate?

**3. Payment Method Analysis**
- Which payment method is used most frequently?
- Which payment method generates the highest transaction value?
- What is the failure rate for each payment method?

**4. Merchant Analysis**
- Which merchants have the highest transaction volume?
- Which merchants generate the highest transaction value?
- How does transaction success vary across merchants?

**5. Customer Analysis**
- Which customers perform the highest number of transactions?
- Which customers have the highest transaction value?

**6. Time-Based Analysis**
- Which months have the highest transaction volume?
- Which days have the highest transaction activity?
- During which hours do most transactions occur?

**7. Product Category Analysis**
- Which product categories generate the highest transaction value?
- Which categories have the highest transaction volume?

---

## 📊 Step 4: KPI Analysis

The following KPIs were calculated to understand overall transaction performance.

| KPI | Result |
|---|---:|
| Total Transactions | 5,000 |
| Successful Transactions | 4,755 |
| Failed Transactions | 146 |
| Pending Transactions | 99 |
| Success Rate | 95.10% |
| Failure Rate | 2.92% |
| Pending Rate | 1.98% |
| Total Transaction Amount | ₹24,787,513.61 |
| Average Transaction Amount | ₹4,957.50 |

*Note: Transaction amount is the sum of product_amount across all transaction statuses.*

---

## 📈 Step 5: Power BI Dashboard Development

Developed an interactive Power BI dashboard to visualize transaction performance and business metrics.

### Dashboard Analysis Areas

- Overall transaction performance.
- Successful, failed, and pending transactions.
- Payment method analysis.
- Merchant performance.
- Transaction amount analysis.
- Customer transaction behaviour.
- Transaction trends over time.

### Dashboard Features

- KPI cards.
- Interactive charts and graphs.
- Transaction status analysis.
- Payment method comparisons.
- Merchant performance analysis.
- Date-based filtering and exploration.

---

## 💡 Step 6: Key Business Insights

Based on the initial dataset analysis:

**1. Transaction Success Performance**

Approximately 95.10% of transactions were successful, indicating a high overall transaction completion rate.

**2. Failed Transactions**

146 transactions failed, representing 2.92% of total transactions.

This highlights an opportunity for payment operations teams to investigate transaction failures and improve payment reliability.

**3. Pending Transactions**

99 transactions were pending, accounting for 1.98% of total transactions.

Monitoring pending transactions can help businesses identify delays and improve transaction resolution processes.

**4. Transaction Value**

The total transaction amount was approximately ₹2.48 crore, with an average transaction value of ₹4,957.50.

This provides an overview of the transaction activity and monetary scale represented in the dataset.

---

## 🏢 Business Impact

This project demonstrates how transaction data can support business operations and decision-making.

The analysis can help businesses:

- Monitor overall payment performance.
- Identify failed and pending transactions.
- Evaluate payment method performance.
- Understand customer transaction behaviour.
- Monitor merchant-level performance.
- Identify transaction trends and patterns.
- Make informed decisions using KPI-based reporting.

---

## 📷 Dashboard Preview

Add your Power BI dashboard screenshot below.

![Digital Wallet Dashboard](Dashboard.png)


---

## 📁 Project Files

| Folder/File | Description |
|---|---|
| Dataset | Original transaction dataset |
| SQL | MySQL queries used for data analysis |
| PowerBI | Interactive Power BI dashboard |
| Dashboard_Screenshots | Dashboard preview images |
| README.md | Project documentation |

---

## 🚀 Conclusion

This project demonstrates the application of SQL and Power BI in analyzing digital wallet transaction data.

By combining data exploration, quality checking, SQL-based analysis, KPI monitoring, and interactive visualization, the project transforms raw transaction records into meaningful business information.

It highlights how data analytics can help organizations monitor payment performance, understand transaction patterns, and support data-driven business decisions.

---

**Project Category:** Data Analytics

**Author:** Pavan Dolle

