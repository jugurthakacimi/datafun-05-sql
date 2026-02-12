-- sql/duckdb/case_retail_query_sales_aggregate.sql
-- ============================================================
-- PURPOSE
-- ============================================================
-- Summarize overall sales activity across ALL stores.
--
-- This query answers:
-- - "What is our total revenue?"
-- - "What is the average sale amount?"
--
-- WHY:
-- - Establishes system-wide performance
-- - Provides a baseline before breaking results down by store
-- - Helps answer:
--   "Is overall performance up or down?"

SELECT
  COUNT(*) AS attendance_count,
  ROUND(SUM(contribution), 2) AS total_revenue,
  ROUND(AVG(contribution), 2) AS avg_attendance_amount
FROM attendance;
