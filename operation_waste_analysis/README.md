Operation – Food Waste Analysis

Part of the Thalia Coffee data analytics project (Le Wagon Data Analytics Bootcamp). This branch covers the operations side of the business: perishable inventory and food waste.

Business question

Thalia Coffee asked: What is working today, and where are the opportunities to support growth?

For operations, this becomes:

How much pastry stock is wasted every day, and what does it cost?
Which products are overproduced?
How much margin could be recovered by matching production to demand?

Data source
Platform: Google BigQuery, dataset thalia-coffee

Tables used:
pastry_inventory: daily pastry stock per store (start of day quantity, quantity sold, waste)
sales_receipts: every transaction (used for sales and margin)

Period analysed: April 1 – April 30, 2019
Stores: Times Square, Financial District, Queens

Disclaimer: the data comes from Kaggle and is not real business data. It must only be used for training purposes, not for any external analysis.

Approach

All transformations were done in Google BigQuery, using SQL views and calculated fields in Google Data Studio.
The queries are saved in the sql/ folder.

Cleaning: data types, unique identifiers, missing values
Exploration: stock vs. sales patterns per product and per store
Views (analysis-ready tables): waste per product, stock status, margin vs. potential margin

Visualisation: dashboard built in Data Studio

SQL views
sql/01_waste_by_product.sql

Daily waste per product and per store.

Column	Description
sales_outlet_id	Store identifier
transaction_date	Date of the transaction
product_id	Product identifier
start_of_day	Inventory at the start of the day
quantity_sold	Quantity sold during the day
waste	start_of_day - quantity_sold
waste_rate	(waste / start_of_day) * 100
product_type	Type of product
product	Product name
current_retail_price	Selling price
product_cost	Cost of the product
day_of_week	Day of the week
waste_cost	product_cost * waste
sql/02_status_by_product_daily.sql

Daily stock status per product and per store.

Column	Description
product_id	Product identifier
coffee_shop_id	Store identifier
transaction_date	Date of the transaction
sum_start_day	SUM(start_of_day)
inventory_remaining	sum_start_day - sum_quantity_inventory
receipt_remaining	sum_start_day - qty_receipt
statuts	Status of the product: waste, low inventory or sold out
product	Product name


Key findings
95.1% of end-of-day stock results are waste, 4.2% are low inventory and only 0.7% are sold out (all stores combined).
Overproducing pastries costs $10,057 per month in waste.
Current margin on pastries is $3,464, versus a potential margin of $12,823.
Cutting production by about 57% would roughly quadruple the margin.
Ginger Scone is the biggest opportunity: 48 are produced at the start of the day, but only about 14 are sold. Producing 15 a day instead of 48 could add about $4.4K per month.
Recommendation

Match pastry production to real demand. The roughly $10K lost per month represents about $120K per year, enough to furnish a new coffee shop.

Dashboard

Food Waste Evaluation – Data Studio : https://datastudio.google.com/reporting/355408f9-3b77-4fca-95e4-fe6aa25177b9

Author

Fanny Page – part of a team of three with Lara Champagne and Zoen Fejer.
