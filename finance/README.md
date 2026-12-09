# Thalia Coffee — Financial Analysis

**Author:** Zoen Fejer
**Role:** Finance Lead
**Project:** Le Wagon — Data Analytics Final Project
**Date:** December 2026

## Project Overview

Thalia Coffee is a fictional New York City coffee chain operating across three stores: Queens, Financial District and Times Square.

The objective of this financial analysis is to establish a clear understanding of the company's current financial performance, identify key revenue drivers and uncover opportunities for future growth.

## Financial Objectives

- Evaluate overall company and individual store performance.
- Identify the main drivers of revenue.
- Assess gross profitability across stores and product groups.
- Understand daily and weekly revenue trends.
- Compare actual revenue against established sales targets.

## Data Architecture

The financial data model follows a three-layer architecture within Google BigQuery:

| Layer | Description |
|---|---|
| `thalia_raw` | Original source data |
| `thalia_int` | Cleaned and transformed data |
| `thalia_mart` | Business-ready analytical data |

The `finance_mart` combines cleaned sales receipts with product information to create a centralized financial data model supporting company-wide and store-level analysis.

## Key Performance Indicators

| KPI | Calculation |
|---|---|
| Revenue | SUM(product_total_amount) |
| COGS | Quantity × Product Cost |
| Gross Profit | Revenue − COGS |
| Gross Profit Margin | Total Gross Profit / Total Revenue |
| Revenue Contribution | Segment Revenue / Total Revenue |
| Target Achievement | Actual Revenue / Target Revenue |

## Financial Results

**Analysis period:** April 2019

| Metric | Result |
|---|---:|
| Sales line items | 49,753 |
| Total Revenue | $233,635.95 |
| Total COGS | $87,380.61 |
| Total Gross Profit | $146,255.34 |
| Gross Profit Margin | 62.60% |

## Data Validation

The reconstructed financial data mart was validated against the existing BigQuery table.

- Matching row counts
- Matching total revenue
- Matching total COGS
- Matching total gross profit
- Verified dashboard functionality

All aggregate financial validation checks passed successfully.

## Financial Dashboard

Financial insights were visualized using Looker Studio, allowing users to explore overall company performance and compare financial results across all three stores.

The dashboard is available in the main project branch.

## Repository Structure

```text
finance/
├── README.md
└── sql/
    └── finance_mart.sql
```

## Tools & Technologies

- Google BigQuery
- SQL
- Looker Studio
- Git & GitHub
- Visual Studio Code

## Limitations

- The analysis covers a single month of historical data.
- Product cost is used to calculate COGS.
- Operating expenses, labour costs and rent are not included in profitability calculations.
- Aggregate validation was completed, but full row-level equivalence was not verified.

## Future Opportunities

- Monitor financial performance over longer periods.
- Develop more accurate sales targets using historical performance.
- Investigate differences in product profitability across stores.
- Incorporate operating expenses to evaluate net profitability.
- Develop revenue forecasting models.
