# Superstore Business Performance Analysis

## Problem
A retail company wants to know which products, regions and categories give the most sales and profit, and where it loses money.

## Dataset
Sample Superstore dataset from Kaggle (9,994 rows). This is a sample dataset, not a real company.

## Tools
Excel, SQL (SQLite), Python (pandas, matplotlib), Power BI

## Key findings
1. Sales and profit grew every year (sales about 484K in 2014 to about 733K in 2017).
2. Furniture has high sales (about 742K) but only about 2.5% margin, vs about 17% for Technology and Office Supplies.
3. Discounts of 30% or more have negative average profit.
4. West is the top region. Central has the weakest margin (about 7.9%).
5. The 10 worst products lose about 29K in total.

These are observations from the data. Any recommendations (for example, reviewing discount rules on low-margin items) are suggestions to evaluate, not proven results.

## Validation
Totals matched across Excel, SQL and Python: sales 2,297,200.86, profit 286,397.02, 5,009 orders.

## Data cleaning
Excel misread the day and month in the dates. I reloaded the file with the US date format and checked it against the CSV. 0 missing values, 0 duplicate rows.

## Dashboard
![Dashboard](dashboard.png)

## Business analysis
5 requirements (REQ-01 to REQ-05) are in requirements.xlsx. AS-IS and TO-BE process diagrams are in as_is_process.drawio.png and to_be_process.drawio.png. The process is assumed for a sample dataset.

## What I did
I cleaned the data, analysed it in Excel, SQL and Python, built the Power BI dashboard, and wrote the requirements and process diagrams.

## Limitations
Sample data, no inventory or cost-level data, and the recommendations are untested.
