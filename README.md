# Global Sales & Profitability Analysis

**NIKHILSINGH RAJPUT** · Data Analyst Internship at Primeor Solutions · Excel, MySQL and Power BI

Which markets generated the most sales, and where did those sales translate into profit? I used a Kaggle retail dataset covering 2011–2014 to compare seven markets, three product categories and individual product lines.

**Tables stood out as the only subcategory with a net loss.** They recorded a loss of 64,113.45 even though Furniture, their parent category, earned 286,124.88 overall. A category-level report alone would hide that loss.

## Results at a glance

| Metric | Result |
|---|---:|
| Sales | 12,635,222 |
| Recorded profit | 1,467,497.61 |
| Line items after removing exact duplicates | 51,271 |
| Line items with negative profit | 12,538 of 51,257 with known profit (24.46%) |

Amounts use the source dataset’s units. I calculated these figures from the source CSV after removing exact duplicates. The workbook and dashboard may differ if they use other cleaning rules or filters.

## Where sales and profit diverged

| Product category | Sales | Recorded profit |
|---|---:|---:|
| Technology | 4,742,975 | 663,200.15 |
| Furniture | 4,105,771 | 286,124.88 |
| Office Supplies | 3,786,476 | 518,172.58 |

Technology led both measures. Furniture outsold Office Supplies but earned about 232,048 less profit. By market, APAC led sales at 3,581,785, followed by the EU at 2,937,166.

**Recommended next step** — Break down Tables by market and discount range. Compare profit and shipping costs for similar products within each market before changing pricing or shipping policies. The totals alone cannot explain the loss.

## Project files

| Local folder | Contents |
|---|---|
| `DATASET/` | Source CSV and Excel workbook used for data preparation |
| `SQL QUERIES/` | MySQL table setup and queries for product, customer, regional, monthly and shipping analysis |
| `DASHBOARD/` | Power BI report with three pages — Executive Overview, Sales Analysis, and Product & Customer Insights |
| `INSIGHTS REPORT/` | Executive summary of the internship analysis |

The dataset came from Kaggle. The exact listing and redistribution license are unverified. The CSV, workbook, Power BI file and PDF are kept out of the public version. Running the full workflow requires local copies.

## How to review the analysis

1. In Excel, check the source dates in day-first order, remove exact duplicate rows and convert sales values containing thousands separators to numbers. Keep unknown profit values blank.
2. In MySQL Workbench, run the setup script in `SQL QUERIES/`. It creates `sales_db.sales_data`. Check that the table is empty before importing.
3. Export the cleaned sheet as CSV. Match the 22 schema columns, including the English month name derived from `order_date` in `months`. Use `YYYY-MM-DD` dates and import missing values as SQL `NULL`.
4. Select `sales_db` and run the analysis queries. For the subcategory comparison above, run the additional query below.
5. With a local copy of the Power BI report, update the data source in Power BI Desktop and refresh the visuals.

```sql
SELECT category, sub_category,
       ROUND(SUM(profit), 2) AS recorded_profit,
       COUNT(*) - COUNT(profit) AS missing_profit_rows
FROM sales_db.sales_data
GROUP BY category, sub_category
ORDER BY recorded_profit;
```

## How to interpret the counts

- The CSV contained 51,325 rows. Removing 54 exact repeats left 51,271 line items. This assumes identical rows were accidental duplicates.
- Profit was missing on 14 lines. These lines contribute to sales but are excluded from the negative-profit percentage. Customer names were missing on 79 lines.
- Of 25,029 distinct order IDs, 658 appeared on multiple order dates. An order can also contain several products. The 24.46% figure measures loss-making **line items**. An order-level loss rate requires a verified order identifier.
