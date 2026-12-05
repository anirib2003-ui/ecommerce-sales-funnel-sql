-- ============================================================================
-- Query 02: Stage-to-Stage & Overall Funnel Conversion Rates
-- Description: Calculates step-by-step conversion percentages and overall
--              visitor-to-buyer conversion rate using safe division (NULLIF).
-- Key Output:  View-to-Cart: 28.53% (bottleneck) | Payment-to-Purchase: 93.10% | Overall: 15.63%
-- ============================================================================

WITH funnel_stages AS (
  SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS stage_1_views,
    COUNT(DISTINCT CASE WHEN event_type = 'add_to_cart' THEN user_id END) AS stage_2_cart,
    COUNT(DISTINCT CASE WHEN event_type = 'checkout_start' THEN user_id END) AS stage_3_checkout,
    COUNT(DISTINCT CASE WHEN event_type = 'payment_info' THEN user_id END) AS stage_4_payment,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS stage_5_purchase
  FROM `sales-funnel-project-516818.ecommerce_analysis.ecommerce_events`
  WHERE event_date >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY))
)

SELECT
  stage_1_views,
  stage_2_cart,
  ROUND(stage_2_cart * 100.0 / NULLIF(stage_1_views, 0), 2) AS view_to_cart_rate,
  stage_3_checkout,
  ROUND(stage_3_checkout * 100.0 / NULLIF(stage_2_cart, 0), 2) AS cart_to_checkout_rate,
  stage_4_payment,
  ROUND(stage_4_payment * 100.0 / NULLIF(stage_3_checkout, 0), 2) AS checkout_to_payment_rate,
  stage_5_purchase,
  ROUND(stage_5_purchase * 100.0 / NULLIF(stage_4_payment, 0), 2) AS payment_to_purchase_rate,
  ROUND(stage_5_purchase * 100.0 / NULLIF(stage_1_views, 0), 2) AS overall_conversion_rate
FROM funnel_stages;