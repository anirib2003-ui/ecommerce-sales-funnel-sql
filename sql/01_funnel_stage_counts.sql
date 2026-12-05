-- ============================================================================
-- Query 01: E-Commerce Sales Funnel Stage Counts
-- Description: Counts unique users progressing through each of the 5 funnel
--              stages over a rolling 30-day window.
-- Key Output:  5,520 views -> 1,575 carts -> 1,137 checkouts -> 927 payment -> 863 purchases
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

SELECT *
FROM funnel_stages;