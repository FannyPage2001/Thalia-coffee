-- VIEW : operation_inventory_status_marts

WITH clean_receipt AS (
SELECT transaction_date, coffee_shop_id, product_id, sum(quantity) AS qty_receipt
FROM `thalia-coffee.thalia_int.sales_receipts_cleaned_view`
WHERE product_id IN (69,73,70,71,72)
group by transaction_date, coffee_shop_id, product_id
order by transaction_date, coffee_shop_id
),

clean_inventory as(
SELECT sales_outlet_id AS coffee_shop_id, transaction_date, product_id, sum(start_of_day) AS sum_start_day, sum(quantity_sold) AS sum_quantity_inventory
FROM `thalia-coffee.thalia_int.pastry_inventory_int`
group by sales_outlet_id, transaction_date, product_id
order by transaction_date
),

VERIFICATION AS (
SELECT *
FROM clean_inventory
FULL JOIN clean_receipt
USING (product_id,coffee_shop_id,transaction_date)
ORDER BY transaction_date, coffee_shop_id
),

TEST AS(
SELECT *, sum_quantity_inventory AS qty_sold_inventory, qty_receipt AS qty_sold_receipt,
  sum_start_day - sum_quantity_inventory  AS inventory_remaining,
  sum_start_day - qty_receipt AS receipt_remaining
FROM `thalia-coffee.thalia_int.test`
),

STATUT AS (
select * EXCEPT(sum_quantity_inventory,qty_receipt,qty_sold_inventory,qty_sold_receipt),
CASE
WHEN inventory_remaining = 0 THEN "sold out"
WHEN inventory_remaining BETWEEN 1 AND 3 THEN 'low inventory'
WHEN inventory_remaining >3 THEN "waste"
ELSE NULL
END AS statuts
from test
)

SELECT product_id, coffee_shop_id, transaction_date, sum_start_day, inventory_remaining, receipt_remaining, statuts, product
FROM statut
LEFT JOIN `thalia-coffee.thalia_int.product_int`
USING (product_id)
