-- goal: initially have promotion analysis. Used it to understand customer behaviour per segment
-- graph created from this table: Purchasing Behaviour (category, product purchases)


-- # Rows to keep from sales_receipt_cleaned_view and added category and name from product_int
WITH purchase AS(
    SELECT sales.unique_transaction_id, sales.transaction_date, sales.half_hour_slot,sales.coffee_shop_id,sales.customer_id,
    CASE
      WHEN sales.customer_id = 0 THEN FALSE
      WHEN sales.customer_id > 0 THEN TRUE
    END AS registered_customer,
    sales.product_id,
    product.product_group,
    product.product_category,
    product.product as product_name,
    sales.promo_item,
    sales.quantity
  FROM `thalia-coffee.thalia_int.sales_receipts_cleaned_view` as sales
  JOIN `thalia-coffee.thalia_int.product_int` AS product
  ON sales.product_id = product.product_id
  ORDER BY sales.transaction_date, sales.half_hour_slot
),

-- #Importing purchase cost of product and unit price into table
with_cost AS (
  SELECT purchase.*,
  product.product_cost,
  product.current_retail_price as unit_price
  FROM purchase as purchase
  JOIN `thalia-coffee.thalia_int.product_int` AS product
  ON purchase.product_id = product.product_id
  ORDER BY purchase.transaction_date, purchase.half_hour_slot
)
,

-- #Adding promo price manually And total sale
before_discount AS (
  SELECT *,
    CASE
      WHEN product_id = 9 AND promo_item IS TRUE THEN 12
      WHEN product_id = 72 AND promo_item IS TRUE THEN 2.65
      WHEN product_id = 87 AND promo_item IS TRUE THEN 2.1
      ELSE 0
    END AS unit_promo_price,
    quantity*unit_price AS total_sale
  FROM with_cost
),

-- # Calculating the discount amount
discounted_amount AS (
  SELECT *,
    CASE
      WHEN promo_item IS TRUE THEN ROUND(total_sale - (unit_promo_price*quantity),2)
      ELSE 0
    END AS discount_amount
  FROM before_discount
),

-- # Adding final calculations: % discount, net_total and net_margin
net_percents AS (
  SELECT *,
  ROUND(discount_amount/total_sale,2) as discount_percent,
  total_sale - discount_amount AS net_total_sale,
  ROUND(total_sale - discount_amount - (product_cost * quantity),2) AS net_margin,
  ROUND((total_sale - discount_amount - (product_cost * quantity))/ (total_sale - discount_amount),2) AS net_margin_percent
FROM discounted_amount
)

-- #Adding the segment_name

SELECT np.*,
seg.segment_name
FROM net_percents as np
LEFT JOIN `thalia-coffee.thalia_mart.customer_segment_mart` as seg
ON np.customer_id = seg.customer_id
