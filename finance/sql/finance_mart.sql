-- Project: Thalia Coffee
-- Author: Zoen Fejer
-- Department: Finance
-- Purpose: Build the financial data mart for
-- company-wide and store-level financial analysis.

CREATE OR REPLACE TABLE `thalia-coffee.thalia_mart.finance_mart` AS

SELECT
    s.unique_transaction_id,
    s.customer_id,
    s.transaction_date,
    s.week_number AS week,
    s.week_day_number,
    s.week_day,
    s.half_hour_slot AS time_slot,
    s.coffee_shop_id AS store_id,
    s.product_id,
    p.product_group,
    p.product_category,
    s.quantity AS qty,
    p.product_cost,
    s.product_total_amount,

    ROUND(s.quantity * p.product_cost, 2) AS cogs,

    ROUND(
        s.product_total_amount - (s.quantity * p.product_cost), 2
    ) AS gross_profit,

    ROUND(
        SAFE_DIVIDE(
            s.product_total_amount - (s.quantity * p.product_cost),
            s.product_total_amount
        ), 4
    ) AS gross_profit_margin

FROM `thalia-coffee.thalia_int.sales_receipts_cleaned_view` AS s

LEFT JOIN `thalia-coffee.thalia_int.product_int` AS p
    ON s.product_id = p.product_id;

-- DATA VALIDATION
-- Row count:    49,753
-- Revenue:      $233,635.95
-- COGS:         $87,380.61
-- Gross profit: $146,255.34
-- All aggregate validation checks passed.
-- Full row-level validation pending.
