-- sql/duckdb/case_retail_query_sales_by_category.sql
-- ============================================================
-- PURPOSE
-- ============================================================
-- Break overall sales performance down by product category.
--
-- This query answers:
-- "How many sales and how much revenue do we have by category?"
--
-- WHY:
-- - Overall totals hide important differences.
-- - Grouping lets us compare parts of the system.
-- - This often reveals where action is needed:
--   * Which categories drive revenue?
--   * Which categories underperform?
--
-- IMPORTANT:
-- This query uses GROUP BY but does NOT join tables yet.
-- We are still working only with the dependent/child table (sale).

SELECT
  attendee_type,
  COUNT(*) AS attendance_count,
  ROUND(SUM(contribution), 2) AS total_revenue,
  ROUND(AVG(contribution), 2) AS avg_contribution_amount
FROM attendance
GROUP BY attendee_type
ORDER BY total_revenue DESC;
