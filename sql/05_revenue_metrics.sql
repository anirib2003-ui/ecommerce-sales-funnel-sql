-- ============================================================================
-- Query 05: Revenue Funnel & Unit Economics KPIs
-- Description: Computes total revenue, Average Order Value (AOV), revenue per
--              buyer, and revenue per visitor for CAC benchmarking.
-- Key Output:  Total Revenue: $112,339.15 | AOV: $130.17 | RPV: $20.35
-- ============================================================================

WITH funnel_revenue AS (
  SELECT
    COUNT(DISTINCT CASE WHEN event_type = 'page_view' THEN user_id END) AS total_visitors,
    COUNT(DISTINCT CASE WHEN event_type = 'purchase' THEN user_id END) AS total_buyers,
    SUM(CASE WHEN event_type = 'purchase' THEN amount END) AS total_revenue,
    COUNT(CASE WHEN event_type = 'purchase' THEN 1 END) AS total_orders
  FROM `sales-funnel-project-516818.ecommerce_analysis.ecommerce_events`
  WHERE event_date >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY))
)

SELECT
  total_visitors,
  total_buyers,
  total_orders,
  ROUND(total_revenue, 2) AS total_revenue,
  ROUND(total_revenue / NULLIF(total_orders, 0), 2) AS average_order_value,
  ROUND(total_revenue / NULLIF(total_buyers, 0), 2) AS revenue_per_buyer,
  ROUND(total_revenue / NULLIF(total_visitors, 0), 2) AS revenue_per_visitor
FROM funnel_revenue;