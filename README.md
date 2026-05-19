# #🛒 Retail Sales Analysis — SQL Project********





> **An end-to-end SQL project analyzing retail sales data across customers, products, regions, and time — uncovering business-critical insights using advanced query techniques.**

---

## 📌 Project Overview

This project simulates a real-world retail analytics workflow. Starting from raw transactional data, it covers **data cleaning**, **transformation**, and **15 business analysis queries** — the kind of questions a Sales Manager or Business Analyst would actually ask.

The analysis spans customer behavior, profitability, shipping efficiency, seasonality, and growth trends — all through pure SQL.

---

## 🗂️ Dataset Description

Two tables form the core of this project:

### `sales`

| Column                      | Description                            |
| --------------------------- | -------------------------------------- |
| Row_ID                      | Unique row identifier                  |
| Order_ID                    | Unique order identifier                |
| Order_Date                  | Date the order was placed              |
| Ship_Date                   | Date the order was shipped             |
| Ship_Mode                   | Shipping method used                   |
| Customer_ID / Customer_Name | Customer details                       |
| Region / State / City       | Geographic data                        |
| Category / Sub-Category     | Product classification                 |
| Sales                       | Revenue from the order                 |
| Quantity                    | Units sold                             |
| Discount                    | Discount applied (%)                   |
| Profit                      | Profit earned                          |
| Returned                    | Whether the item was returned (Yes/No) |
| Retail_Sales_People         | Salesperson assigned                   |

### `calender_file`

A custom date dimension table containing Year, Quarter, Month, Week, and Day-level attributes — used for all time-series and seasonal analyses.

---

## 🛠️ Data Cleaning & Preparation

Before any analysis, the raw data was cleaned and structured:

- Converted `Date`, `OrderDate`, and `ShipDate` from string format (`DD-MM-YYYY`) to proper SQL `DATE` type using `STR_TO_DATE()`
- Renamed malformed column `ï»¿Row_ID` (BOM encoding issue) to `Row_ID` using `ALTER TABLE`
- Modified column data types with `ALTER TABLE ... MODIFY`
- Performed a comprehensive **NULL value audit** across all columns in the calendar table

---

## 📊 Business Questions Answered

### 📈 Growth & Trends

| #   | Analysis                                 | Technique Used                           |
| --- | ---------------------------------------- | ---------------------------------------- |
| 1   | **Year-over-Year Sales & Profit Growth** | `JOIN`, `GROUP BY`, `ROUND()`            |
| 2   | **Month-over-Month (MoM) Growth %**      | `LAG()` Window Function, CTE             |
| 3   | **30-Day Moving Average Sales**          | `AVG() OVER()` with sliding window frame |

### 🗓️ Seasonality

| #   | Analysis                                            | Technique Used             |
| --- | --------------------------------------------------- | -------------------------- |
| 4   | **Weekend Effect** — Sales & Returns by Day of Week | `CASE`, `JOIN`, `GROUP BY` |
| 5   | **Best Quarter by Year**                            | `GROUP BY` Year + Quarter  |

### 💸 Profitability & Loss

| #   | Analysis                                          | Technique Used                             |
| --- | ------------------------------------------------- | ------------------------------------------ |
| 6   | **Discount Trap** — Sub-categories bleeding money | `AVG(discount)`, `SUM(profit)`, `GROUP BY` |
| 7   | **Top 10 Loss-Making Customers**                  | `HAVING`, `ORDER BY`, `LIMIT`              |
| 8   | **Most Profitable City-State Routes**             | `HAVING` filter on order count             |

### 🚚 Shipping & Returns

| #   | Analysis                                | Technique Used                       |
| --- | --------------------------------------- | ------------------------------------ |
| 9   | **Shipping Delay by Ship Mode**         | `DATEDIFF()`, `AVG()`                |
| 10  | **Late Delivery Impact on Return Rate** | CTE, `CASE`, conditional aggregation |
| 11  | **Return Rate by Region**               | `CASE WHEN`, percentage calculation  |

### 👤 Customer Analytics

| #   | Analysis                             | Technique Used                                 |
| --- | ------------------------------------ | ---------------------------------------------- |
| 12  | **Customer Segmentation (Mini RFM)** | CTE, `CASE WHEN` tiering logic                 |
| 13  | **Pareto Principle (80/20 Rule)**    | Running totals with `SUM() OVER()`, subqueries |
| 14  | **Customer Churn Detection**         | Multi-year `IN` / `NOT IN` subquery logic      |
| 15  | **Salesperson Performance**          | `GROUP BY`, `ORDER BY` profit margin           |

---

## 💡 Key Insights

- 📉 **Certain sub-categories have high discount rates but negative profits** — a clear sign of a discount trap eroding margins.
- 🔄 **One region consistently shows the highest return rate**, pointing to a potential logistics or product-fit issue.
- 🏆 **~20% of customers drive ~80% of revenue**, validating the Pareto Principle in this dataset.
- 🚢 **Late deliveries (>3 days) correlate with a significantly higher return rate** compared to on-time deliveries.
- 📆 **Certain quarters and months spike in sales**, suggesting seasonality that can be leveraged for inventory planning.
- ⚠️ **Several customers generate negative profit** despite high sales volume — a priority segment for re-evaluation.

---

## 🧰 SQL Concepts & Techniques Used

```
✅ Joins (INNER JOIN)           ✅ CTEs (WITH clause)
✅ Window Functions             ✅ LAG() for period comparison
✅ CASE WHEN logic              ✅ Conditional Aggregation
✅ DATEDIFF()                   ✅ STR_TO_DATE()
✅ Subqueries                   ✅ HAVING clause filtering
✅ Running Totals               ✅ 30-Day Moving Average
✅ Data Type Modification       ✅ NULL Auditing
```

---

## 📁 Project Structure

```
📦 retail-sales-sql-analysis
 ┣ 📄 README.md
 ┣ 📄 Sales_analysis.sql       ← All queries (cleaning + analysis)
 ┣ 📄 sales.csv                ← Raw sales transaction data
 ┗ 📄 calender_file.csv        ← Date dimension table
```

---

## How to Run

1. Import `sales.csv` and `calender_file.csv` into your MySQL database.
2. Run the **Data Cleaning** section of `Sales_analysis.sql` first.
3. Execute any analysis query block independently — each is self-contained.

> **Recommended Tool: MySQL Workbench 8.0+**

---

## 🙋‍♂️ About Me

I'm an Jr.Data Analyst with a passion for turning raw data into business decisions.  
This project reflects my ability to work with real-world messy datasets and answer meaningful business questions using SQL.

📫 Connect with me on [Email: princesaini2681@gmail.com ](#) · www.linkedin.com/in/ankit-saini-6aaba781

[Portfolio](#)

---

*If you found this project useful, please consider giving it a ⭐*




































