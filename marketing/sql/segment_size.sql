-- goal: Extract data for specific graphs
-- graph created from this table: Customer Value Per Segment, Size of Segment


SELECT segment
, segment_name
, nb_customers
, SUM(nb_customers) OVER () AS total_customers
, segment_value
, ROUND((segment_value/ nb_customers),2) AS customer_value
FROM `thalia-coffee.thalia_mart.segment_full_info_view`
