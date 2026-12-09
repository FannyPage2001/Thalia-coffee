# Thalia Coffee

Data Analytics Bootcamp project – Le Wagon (December 2026)

Thalia Coffee is a coffee shop chain with three locations in New York: **Times Square**, **Financial District** and **Queens**. This project analyses their April 2019 data to understand how the business performs and where it can grow.
## Dashboard

[Thalia Coffee – Data Studio](https://datastudio.google.com/reporting/355408f9-3b77-4fca-95e4-fe6aa25177b9)

## Business question

*What is working today, and where are the opportunities to support growth?*

To answer it, the project is split into three parts:

| Part | Focus | Branch | Author |
|------|-------|--------|--------|
| Operations | Perishable inventory and food waste | `operation_waste_analysis` | [Fanny Page](https://github.com/FannyPage2001) |
| Marketing | Customer segmentation and marketing strategies | `...` | [Lara Champagne](https://github.com/larachampagne) |
| Finance | Revenue, gross profit and store performance | `...` | [Zoen Fejer](https://github.com/zoenfejer) |

## Data source

The data comes from Kaggle and is not real business data. It must only be used for training purposes, not for any external analysis.

- **Period analysed:** April 1 – April 30, 2019
- **6 source tables:**
  - `customers`: customer profiles and age
  - `sales_receipts`: every transaction
  - `products`: product catalog and categories
  - `store_outlet`: the 3 store locations
  - `sales_targets`: revenue targets
  - `pastry_inventory`: pastry stock

## Approach

1. **Cleaning:** data types, unique identifiers, missing values
2. **Views built in BigQuery (SQL):** exploration and analysis-ready tables
   - Operations: Fanny Page
   - Marketing: Lara Champagne
   - Finance: Zoen Fejer
3. **Customer segmentation in Python:** Gaussian Mixture Model on customer value and visit frequency
4. **Visualisation in Data Studio:** dashboards on store performance, customer segments and perishable inventory

## Key findings

- **Strong business overall:** April revenue of about $234K, with a gross profit of about $146K (63% margin). All three stores largely exceeded their revenue targets.
- **Beverages drive sales:** they represent roughly 77–80% of revenue in every store, with a peak between about 7:30 and 10:30 am.
- **Three customer segments:** Core Older Clientele (largest segment), Young Occasional Visitors (biggest opportunity) and Loyal Customers (most frequent, about 14 visits per customer).
- **Marketing opportunity:** one extra order per Young Occasional Visitor would add about +$5.2K.
- **Food waste:** overproducing pastries costs about $10K per month, roughly $120K per year. Matching production to demand could greatly increase the margin.

## Repository structure

```
thalia-coffee/
├── README.md
├── operation_waste_analysis/
├── ...   (marketing branch)
└── ...   (finance branch)
```

Each part has its own folder with its own README and SQL queries.

## Authors

## Authors

- [Fanny Page](https://github.com/FannyPage2001)
- [Lara Champagne](https://github.com/larachampagne)
- [Zoen Fejer](https://github.com/zoenfejer)
