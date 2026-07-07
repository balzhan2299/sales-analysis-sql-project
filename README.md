# Sales Analysis SQL Project

## Project Overview

This project focuses on analyzing sales performance using SQL.

The goal of this analysis is to identify key business metrics, analyze sales trends, evaluate product performance and compare warehouse efficiency.

## Tools Used

- SQL
- MySQL
- JOINs
- Aggregations
- Common Table Expressions (CTE)
- Window Functions (LAG, SUM OVER, RANK)

---

# Database Structure

The project contains the following tables:

## public_sales

Sales transactions:

- order_id
- item_id
- sale_date
- quantity
- sale_amount


## public_items

Product information:

- item_id
- item_name


## public_wb

Warehouse information:

- warehouse_id
- warehouse_name
- location_city


## public_stocks

Bridge table connecting products and warehouses:

- item_id
- warehouse_id


---

# Business Questions

The analysis answers the following questions:

1. What is the total revenue?
2. How many products were sold?
3. What is the average order value?
4. Which products generate the highest revenue?
5. How does revenue change month by month?
6. Which warehouses generate the most revenue?
7. What percentage of total revenue comes from each warehouse?


---

# Key Metrics

## Overall Sales Performance

Total Revenue:

**227.19M KZT**

Total Orders:

**1,573**

Products Sold:

**16,366**

Average Order Value:

**144,433 KZT**


---

# Product Analysis

Top revenue-generating products:

1. Tablet
2. Jeans
3. Shoes
4. Camera
5. Jacket


---

# Sales Trend Analysis

The highest monthly revenue was recorded in:

**October 2024 — 21.1M KZT**

February 2024 showed the highest monthly growth:

**+1104% compared with January**

This increase was influenced by a low comparison base.


---

# Warehouse Analysis

Warehouse performance was analyzed using:

- Revenue ranking
- Revenue contribution percentage


SQL techniques:

- JOIN
- GROUP BY
- RANK()
- SUM() OVER()


---

# Business Insights

- Sales remained stable between March and November 2024.
- October 2024 was the strongest month by revenue.
- Several products generated a significant share of total revenue.
- Warehouse performance differs significantly, which can help identify optimization opportunities.


---

# Author

Balzhan Muratovna

Data Analyst Portfolio Project


