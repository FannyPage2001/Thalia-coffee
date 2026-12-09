-- VIEW : operation_waste_marts

WITH join_info AS (
SELECT sales_outlet_id, transaction_date, product_id, start_of_day, quantity_sold, waste, `% waste` AS waste_rate, product_type, product, current_retail_price, product_cost
FROM `thalia-coffee.thalia_int.pastry_inventory_int`
LEFT JOIN `thalia-coffee.thalia_int.product_int`
USING (product_id)
)

SELECT
  *,
  FORMAT_DATE('%A', transaction_date) AS day_of_week,
  ROUND(product_cost*waste,2) AS waste_cost
FROM join_info
