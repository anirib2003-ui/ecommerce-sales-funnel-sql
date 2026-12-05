-- ============================================================================
-- Query 03: Marketing Channel & Traffic Source Performance
-- Description: Evaluates traffic volume and conversion efficiency across
--              acquisition channels (organic, email, paid_ads, social).
-- Key Output:  Email converts at 34.97% vs. Social at 7.14%
-- ============================================================================

WITH source_funnel AS (
  SELECT
    traffic_source,
    COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS views,
    COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS carts,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS purchases
  FROM `sales-funnel-project-516818.ecommerce_analysis.ecommerce_events`
  WHERE event_date >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY))
  GROUP BY traffic_source
)

SELECT
  traffic_source,
  views,
  carts,
  purchases,
  ROUND(carts * 100.0 / NULLIF(views, 0), 2) AS cart_conversion_rate,
  ROUND(purchases * 100.0 / NULLIF(views, 0), 2) AS purchase_conversion_rate,
  ROUND(purchases * 100.0 / NULLIF(carts, 0), 2) AS cart_to_purchase_conversion_rate
FROM source_funnel
ORDER BY purchases DESC;