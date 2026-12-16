# Thalia Coffee — Data Analytics Project

Thalia Coffee is a fictional New York City coffee chain with three stores: Times Square, Financial District and Queens. Using one month of data, we analyzed its finances, customers and operations to answer one question:

> **What is working today, and where are the opportunities to support growth?**

**[View the interactive dashboard](https://datastudio.google.com/reporting/355408f9-3b77-4fca-95e4-fe6aa25177b9)**

*Final project, Le Wagon Data Analytics Bootcamp, December 2026*

## Key Results

| Area | What we found | Opportunity |
|---|---|---|
| **Finance** | $233.6K in revenue and a 62.6% gross margin, with all three stores above target | Build on beverages, which drive 77–80% of revenue in every store |
| **Marketing** | 3 customer segments identified with machine learning | About **+$5.2K in revenue** from one extra order per customer in the Young Occasional Visitors segment |
| **Operations** | About $10K of pastries wasted in one month | Raise the monthly pastry margin from **$3.5K to $12.8K** by matching production to demand |

## Team

| Part | Focus | Author |
|---|---|---|
| Finance | Revenue, gross profit and store performance | [Zoen Fejer](https://github.com/zoenfejer) |
| Marketing | Customer segmentation and marketing strategy | [Lara Champagne](https://github.com/larachampagne) |
| Operations | Perishable inventory and food waste | [Fanny Page](https://github.com/FannyPage2001) |

## Finance: Store and Revenue Performance

**By Zoen Fejer**

**Goal:** evaluate company and store performance, and identify the main drivers of revenue.

**Method:** built a three-layer data model in BigQuery (raw, cleaned and business-ready data). Row counts, revenue, COGS and gross profit totals were validated against the existing table.

**Results:**

| Metric | April 2019 |
|---|---|
| Sales line items | 49,753 |
| Total revenue | $233,635.95 |
| Total COGS | $87,380.61 |
| Total gross profit | $146,255.34 |
| Gross profit margin | 62.60% |

- All three stores exceeded their revenue targets
- Beverages represent 77–80% of revenue in every store
- Sales peak between about 7:30 and 10:30 a.m.

## Marketing: Customer Segmentation with Machine Learning

**By Lara Champagne**

**Goal:** identify the customer segments, how they differ and what each one is worth, in order to adapt the marketing strategy to each group.

**Method:** prepared the data with SQL in BigQuery, then created the segments in Python with a **Gaussian Mixture Model (GMM)** based on amount spent, number of purchases and age. Several model configurations were tested with scikit-learn's `ParameterGrid`.

**Results:**

- **Core Older Clientele:** the largest segment
- **Loyal Customers:** the most frequent visitors, with about 14 visits per customer in the month
- **Young Occasional Visitors:** the biggest growth opportunity. One extra order per customer would add about $5.2K in revenue

## Operations: Food Waste Analysis

**By Fanny Page**

**Goal:** measure how much pastry stock is wasted, what it costs and how much margin could be recovered.

**Method:** built SQL views in BigQuery comparing daily stock with sales, by product and by store.

**Results:**

- Overproduction costs **$10,057 per month**, or roughly $120K per year at the same pace
- 95.1% of end-of-day stock results show unsold pastries, while only 0.7% show a product sold out
- Cutting production by about 57% would raise the monthly pastry margin from $3,464 to $12,823
- Ginger Scone is the biggest opportunity: 48 are produced each day but only about 14 are sold. Producing 15 could add about $4.4K per month

## Tools & Technologies

- **Google BigQuery & SQL:** data cleaning, data modelling and analysis-ready tables
- **Python & scikit-learn:** customer segmentation (Gaussian Mixture Model)
- **Data Studio:** interactive dashboards
- **Git & GitHub:** version control and collaboration
- **Visual Studio Code:** code editing

## Data Source

The data comes from Kaggle and covers April 1–30, 2019. It is not real business data and must only be used for training purposes.

It includes six source tables: `customers`, `sales_receipts`, `products`, `store_outlet`, `sales_targets` and `pastry_inventory`.

## Limitations

- One month of data is too short to measure recency, churn or seasonality
- Gross profit does not include labour, rent or other operating expenses
- Without marketing spend data, customer acquisition cost (CAC) could not be calculated

## Next Steps

All three parts would benefit from at least one full year of data. With it, we would:

- **Finance:** build a revenue forecasting model that captures seasonality, use it to set more accurate sales targets for each store, and include operating expenses to evaluate net profitability
- **Marketing:** confirm that the segments hold over time, and track marketing spend and promotions to measure their impact
- **Operations:** build a demand forecasting model by product and store, based on day of the week and seasonality, to set daily pastry production and reduce waste

## Repository Structure

```
thalia-coffee/
├── README.md
├── finance/
├── marketing/
└── operation_waste_analysis/
```
