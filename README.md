# Global Sales & Profitability Analysis

**Author:** NIKHILSINGH RAJPUT  
**Internship:** Data Analyst Intern at Primeor Solutions  
**Tools:** Microsoft Excel | MySQL | Power BI  
**Domain:** Retail & Business Analytics

---

## Project Overview

This project analyzes global retail sales and profitability across seven markets between 2011 and 2014.

The analysis focuses on identifying revenue trends, evaluating product performance, understanding customer segments and discovering potential opportunities to improve profitability.

The project was developed during my Data Analyst Internship at Primeor Solutions.

## Dashboard

[View Sales & Profitability Dashboard (PDF)](DASHBOARD/Sales_Dashboard.pdf)

The redesigned static dashboard summarizes the key findings from the analysis across three sections.

- Executive Overview
- Sales Performance
- Product & Customer Insights

## Business Objectives

- Analyze global sales and profitability trends.
- Identify high-performing markets and regions.
- Evaluate product and category performance.
- Identify loss-making product subcategories.
- Understand customer purchasing patterns.
- Evaluate annual sales growth.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| MySQL | Data querying and business analysis |
| Power BI | Original dashboard development and visualization |
| Git & GitHub | Version control and documentation |

## Dataset Overview

| Metric | Value |
|---|---:|
| Dataset Source | Kaggle |
| Analysis Period | 2011–2014 |
| Original Records | 51,325 |
| Exact Duplicate Records Removed | 54 |
| Cleaned Records | 51,271 |
| Distinct Order IDs | 25,029 |
| Markets | 7 |
| Product Categories | 3 |
| Product Subcategories | 17 |

The dataset contains information about sales, profit, discounts, customers, products, geographical markets and shipping operations.

The original Kaggle listing and redistribution license remain unverified.

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Sales | 12,635,222 |
| Total Recorded Profit | 1,467,497.61 |
| Average Discount | 14.29% |
| Negative-Profit Line Items | 12,538 |
| Negative-Profit Percentage | 24.46% |
| Sales Growth in 2014 | 26.1% |

## Project Workflow

### 1. Data Cleaning and Preparation

- Identified and removed exact duplicate records.
- Examined missing values.
- Reviewed date formats.
- Prepared numerical fields for analysis.
- Prepared the dataset for SQL analysis.

### 2. SQL Analysis

Business questions explored using MySQL include:

- Top 10 profitable products
- Top 10 customers by profit
- Region-wise profitability
- Category-wise average profit
- Most profitable product category
- Negative-profit line items
- Monthly sales performance
- Market-wise revenue analysis
- Top-performing product subcategories
- Shipping mode usage

[View SQL Queries](SQL%20QUERIES/queries.sql)

[View Database Setup](SQL%20QUERIES/setup.sql)

### 3. Data Visualization

The original Power BI dashboard was developed to explore sales, profitability, customer segments and product performance.

The published PDF provides a redesigned visual summary of these findings.

## Key Business Insights

### 1. Market Performance

APAC generated the highest sales, followed by the EU and US markets.

| Market | Total Sales |
|---|---:|
| APAC | 3,581,785 |
| EU | 2,937,166 |
| US | 2,297,022 |
| LATAM | 2,163,919 |

### 2. Category Performance

| Category | Sales | Recorded Profit |
|---|---:|---:|
| Technology | 4,742,975 | 663,200.15 |
| Furniture | 4,105,771 | 286,124.88 |
| Office Supplies | 3,786,476 | 518,172.58 |

Technology generated the highest sales and profit.

Furniture generated higher sales than Office Supplies but recorded significantly lower profit.

### 3. Profitability Analysis

- Tables recorded a net loss of 64,113.45.
- Copiers generated the highest recorded profit among product subcategories.
- 24.46% of line items with known profit recorded a loss.
- The Consumer segment contributed approximately 51% of recorded profit.

### 4. Annual Sales Growth

| Year | Total Sales | YoY Growth |
|---|---:|---:|
| 2011 | 2,259,569 | — |
| 2012 | 2,677,479 | 18.5% |
| 2013 | 3,404,254 | 27.1% |
| 2014 | 4,293,920 | 26.1% |

Annual sales increased throughout the four-year analysis period.

## Business Recommendations

- Investigate pricing and discount strategies for Tables.
- Evaluate shipping costs across low-profit product categories.
- Review opportunities to expand profitable Technology products.
- Analyze regional differences in profit margins.
- Evaluate customer retention opportunities within the Consumer segment.
- Use historical monthly sales patterns to support inventory planning.

## Data Quality & Limitations

- Exact duplicate removal assumes identical records were accidental duplicates.
- 14 line items contain missing profit values.
- 79 line items contain missing customer names.
- 658 distinct order IDs appear on multiple order dates.
- Sales records represent individual line items.
- Negative-profit line items cannot automatically be classified as loss-making orders.
- The original internship report uses the term orders for some line-item counts. The figures in this README reflect the corrected interpretation.

## Repository Structure

| Folder | Description |
|---|---|
| [DASHBOARD](DASHBOARD/) | Sales and profitability dashboard PDF |
| [DATASET](DATASET/) | Raw and cleaned datasets |
| [SQL QUERIES](SQL%20QUERIES/) | Database setup and analytical queries |
| [INSIGHTS REPORT](INSIGHTS%20REPORT/) | Original business insights report |

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- SQL Query Development
- Data Aggregation
- Business Intelligence
- KPI Development
- Data Visualization
- Business Reporting
- Analytical Thinking
- Data Validation

## Conclusion

This project demonstrates how retail sales data can be used to evaluate business performance and identify profitability concerns.

One of the most significant findings was that a profitable product category can contain loss-making subcategories. This highlights the importance of analyzing business performance at multiple levels of detail.

---

## Author

**NIKHILSINGH RAJPUT**

B.Tech Computer Science  
Data Analytics | Data Science | Machine Learning

[GitHub Profile](https://github.com/nikhilverse)

[Project Repository](https://github.com/nikhilverse/global-sales-profitability-analysis)