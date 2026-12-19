# Thalia Coffee: Data Analytics Project

> **What is working today, and where are the opportunities to support growth?**

Thalia Coffee is a fictional New York City coffee chain with three stores: **Times Square**, **Financial District** and **Queens**. Using one month of data (April 2019), we analyzed its finances, customers and operations to answer this question.

Final project, **Le Wagon Data Analytics Bootcamp**, December 2026.

**[View the interactive dashboard](https://datastudio.google.com/reporting/355408f9-3b77-4fca-95e4-fe6aa25177b9)**

---

## Table of Contents

1. [Key Results](#key-results)
2. [Team](#team)
3. [Finance: Store and Revenue Performance](#finance-store-and-revenue-performance)
4. [Marketing: Customer Segmentation](#marketing-customer-segmentation-with-machine-learning)
5. [Operations: Food Waste Analysis](#operations-food-waste-analysis)
6. [Tools and Technologies](#tools-and-technologies)
7. [Data Source](#data-source)
8. [Limitations](#limitations)
9. [Next Steps](#next-steps)
10. [Repository Structure](#repository-structure)

---

## Key Results

| Area | What we found | Opportunity |
|---|---|---|
| **Finance** | $233.6K in revenue and a 62.6% gross margin, with all three stores above target | Build on beverages, which drive 77-80% of revenue in every store |
| **Marketing** | 3 customer segments identified with machine learning | About +$5.2K in revenue from one extra order per customer in the Young Occasional Visitors segment |
| **Operations** | About $10K of pastries wasted in one month | Raise the monthly pastry margin from $3.5K to $12.8K by matching production to demand |

---

## Team

| Part | Focus | Author |
|---|---|---|
| Finance | Revenue, gross profit and store performance | [Zoen Fejer](https://github.com/zoenfejer) |
| Marketing | Customer segmentation and marketing strategy | [Lara Champagne](https://github.com/larachampagne) |
| Operations | Perishable inventory and food waste | [Fanny Page](https://github.com/FannyPage2001) |

---

## Finance: Store and Revenue Performance

*By Zoen Fejer*

### Goal

Evaluate company and store performance, and identify the main drivers of revenue. More specifically:

- Evaluate overall company and individual store performance
- Identify the main drivers of revenue
- Assess gross profitability across stores and product groups
- Understand daily and weekly revenue trends
- Compare actual revenue against sales targets

### Method

The data model was built in **Google BigQuery** with a three-layer architecture:

| Layer | Description |
|---|---|
| `thalia_raw` | Original source data |
| `thalia_int` | Cleaned and transformed data |
| `thalia_mart` | Business-ready analytical data |

The `finance_mart` combines cleaned sales receipts with product information to create a centralized financial data model for company-wide and store-level analysis.

### Key Performance Indicators

| KPI | Calculation |
|---|---|
| Revenue | `SUM(product_total_amount)` |
| COGS | Quantity × Product Cost |
| Gross Profit | Revenue − COGS |
| Gross Profit Margin | Total Gross Profit / Total Revenue |
| Revenue Contribution | Segment Revenue / Total Revenue |
| Target Achievement | Actual Revenue / Target Revenue |

### Results (April 2019)

| Metric | Result |
|---|---|
| Sales line items | 49,753 |
| Total revenue | $233,635.95 |
| Total COGS | $87,380.61 |
| Total gross profit | $146,255.34 |
| Gross profit margin | 62.60% |

- All three stores exceeded their revenue targets
- Beverages represent 77-80% of revenue in every store
- Sales peak between about 7:30 and 10:30 a.m.

### Data Validation

The reconstructed financial data mart was validated against the existing BigQuery table: row counts, total revenue, total COGS and total gross profit all matched, and dashboard functionality was verified.

---

## Marketing: Customer Segmentation with Machine Learning

*By Lara Champagne*

### Goal

Identify the customer segments, how they differ and what each one is worth, in order to adapt the marketing strategy to each group.

### Method

- Data prepared with **SQL in BigQuery**
- Segments created in **Python** with a **Gaussian Mixture Model (GMM)**, based on amount spent, number of purchases and age
- Several model configurations tested with scikit-learn's `ParameterGrid`

### Results

| Segment | Highlight |
|---|---|
| **Core Older Clientele** | The largest segment |
| **Loyal Customers** | The most frequent visitors, with about 14 visits per customer in the month |
| **Young Occasional Visitors** | The biggest growth opportunity: one extra order per customer would add about **$5.2K** in revenue |

---

## Operations: Food Waste Analysis

*By Fanny Page*

### Business question

How much pastry stock is wasted every day, and what does it cost? Which products are overproduced? How much margin could be recovered by matching production to demand?

### Method

- **Platform:** Google BigQuery, dataset `thalia-coffee`
- **Tables used:** `pastry_inventory` (daily pastry stock per store: start-of-day quantity, quantity sold, waste) and `sales_receipts` (every transaction, used for sales and margin)
- **Period:** April 1-30, 2019, across the three stores
- **Steps:** cleaning (data types, unique identifiers, missing values), exploration (stock vs. sales per product and per store), SQL views (analysis-ready tables), and a dashboard in Data Studio

### SQL views

**`01_waste_by_product.sql`** gives daily waste per product and per store.

| Column | Description |
|---|---|
| `sales_outlet_id` | Store identifier |
| `transaction_date` | Date of the transaction |
| `product_id` | Product identifier |
| `start_of_day` | Inventory at the start of the day |
| `quantity_sold` | Quantity sold during the day |
| `waste` | `start_of_day - quantity_sold` |
| `waste_rate` | `(waste / start_of_day) * 100` |
| `product_type` | Type of product |
| `product` | Product name |
| `current_retail_price` | Selling price |
| `product_cost` | Cost of the product |
| `day_of_week` | Day of the week |
| `waste_cost` | `product_cost * waste` |

**`02_status_by_product_daily.sql`** gives the daily stock status per product and per store.

| Column | Description |
|---|---|
| `product_id` | Product identifier |
| `coffee_shop_id` | Store identifier |
| `transaction_date` | Date of the transaction |
| `sum_start_day` | `SUM(start_of_day)` |
| `inventory_remaining` | `sum_start_day - sum_quantity_inventory` |
| `receipt_remaining` | `sum_start_day - qty_receipt` |
| `statuts` | Product status: waste, low inventory or sold out |
| `product` | Product name |

### Key findings

- **95.1%** of end-of-day stock results show unsold pastries (waste), **4.2%** low inventory and only **0.7%** sold out (all stores combined)
- Overproduction costs **$10,057 per month**, or roughly **$120K per year** at the same pace
- Current pastry margin is **$3,464**, versus a potential margin of **$12,823**
- Cutting production by about 57% would raise the monthly pastry margin from $3,464 to $12,823
- **Ginger Scone** is the biggest opportunity: 48 are produced each day but only about 14 are sold. Producing 15 could add about **$4.4K per month**

### Recommendation

Match pastry production to real demand.

---

## Tools and Technologies

| Tool | Use |
|---|---|
| Google BigQuery and SQL | Data cleaning, data modelling and analysis-ready tables |
| Python and scikit-learn | Customer segmentation (Gaussian Mixture Model) |
| Looker Studio (Data Studio) | Interactive dashboards |
| Git and GitHub | Version control and collaboration |
| Visual Studio Code | Code editing |

---

## Data Source

The data comes from **Kaggle** and covers **April 1-30, 2019**. It is not real business data and must only be used for training purposes.

It includes six source tables: `customers`, `sales_receipts`, `products`, `store_outlet`, `sales_targets` and `pastry_inventory`.

---

## Limitations

- One month of data is too short to measure recency, churn or seasonality
- Gross profit does not include labour, rent or other operating expenses
- Without marketing spend data, customer acquisition cost (CAC) could not be calculated
- Finance validation covered aggregates only; full row-level equivalence was not verified

---

## Next Steps

All three parts would benefit from at least one full year of data. With it, we would:

- **Finance:** build a revenue forecasting model that captures seasonality, use it to set more accurate sales targets for each store, and include operating expenses to evaluate net profitability
- **Marketing:** confirm that the segments hold over time, and track marketing spend and promotions to measure their impact
- **Operations:** build a demand forecasting model by product and store, based on day of the week and seasonality, to set daily pastry production and reduce waste

---

## Repository Structure

```
thalia-coffee/
├── README.md
├── finance/
│   └── sql/
│       └── finance_mart.sql
├── marketing/
│   ├── .gitignore
│   ├── python machine learning/
│   │   └── segmentation_clustering.ipynb
│   └── sql/
│       ├── customer_segment_mart.sql
│       ├── marketing_mart.sql
│       ├── segment_full_info_view.sql
│       └── segment_size.sql
└── Operation/
    └── sql/
        ├── 01_waste_by_product.sql
        └── 02_status_by_product_daily.sql
```
