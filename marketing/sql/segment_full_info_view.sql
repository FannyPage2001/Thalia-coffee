
-- goal: Adding segment name to the segment_id and evaluate value and frequency behaviour
-- graph created from this table: Segment's Value, Segment's Frequency, Basket Behaviour (avg $ and qty)




WITH takout_fix as (
  SELECT * EXCEPT(nb_takout_orders),
  nb_times_purchased - nb_for_here_orders as nb_takout_orders
  FROM `thalia-coffee.thalia_int.df_segment`
),


group_by_segment as (
  SELECT segment,
   CASE
    WHEN segment = 0 THEN 'Loyal Customer'
    WHEN segment = 1 THEN 'Young Occasional Visitors'
    ELSE 'Core Older Clientele'
  END AS segment_name,
  COUNT (customer_id) as nb_customers,
  CAST(AVG(age) as INT) as avg_age,
  CAST(SUM(total_spent) as INT) as segment_value,
  CAST(AVG(nb_times_purchased) as INT) as frequency,
  CAST(SUM(nb_total_items_purchased) as INT) as total_items,
  ROUND(AVG(avg_basket),2) as avg_basket,
  ROUND(SAFE_DIVIDE(SUM(nb_total_items_purchased), SUM(nb_times_purchased)), 2) AS avg_basket_qty,

  SUM(nb_promo_used) AS total_promo_use,
  ROUND(SAFE_DIVIDE(COUNTIF(nb_promo_used > 0), COUNT(customer_id)), 2) AS pct_clients_using_promo, # % clients who used a promo at least once
  ROUND(SAFE_DIVIDE(SUM(nb_promo_used), SUM(nb_times_purchased)), 2) AS percent_use_of_promo, # % of transactions using a promo

  SUM(nb_takout_orders) as total_takout_orders,
  ROUND(SAFE_DIVIDE(COUNTIF(nb_takout_orders > 0), COUNT(customer_id)),2) AS pct_clients_takout,
  ROUND(SUM(nb_takout_orders) / SUM(nb_times_purchased),2) as percent_takeout_orders,

  SUM(total_ordered_coffee) as total_coffee,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_coffee > 0), COUNT(customer_id)),2) AS pct_clients_coffee, # calculating the % of clients buying this

  SUM(total_ordered_tea) as total_tea,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_tea > 0), COUNT(customer_id)),2) AS pct_clients_tea,

  SUM(total_ordered_bakery) as total_bakery,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_bakery > 0), COUNT(customer_id)),2) AS pct_clients_bakery,

  SUM(total_ordered_flavours) as total_flavour,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_flavours > 0), COUNT(customer_id)),2) AS pct_clients_flavour,

  SUM(total_ordered_coffee_beans) as total_coffee_beans,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_coffee_beans > 0), COUNT(customer_id)),2) AS pct_clients_coffee_beans,

  SUM(total_ordered_loose_tea) as total_loose_tea,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_loose_tea > 0), COUNT(customer_id)),2) AS pct_clients_loose_tea,

  SUM(total_ordered_branded) as total_branded,
  ROUND(SAFE_DIVIDE(COUNTIF(total_ordered_branded > 0), COUNT(customer_id)),2) AS pct_clients_branded,



  FROM takout_fix
  GROUP BY segment
  ORDER BY segment
)

SELECT *
FROM group_by_segment
