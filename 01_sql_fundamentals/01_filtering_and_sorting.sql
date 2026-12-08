-- ============================================================
-- Day 1: Querying, Filtering, NULL Handling & Top-N Analysis
-- Table: hr_ops_tickets
-- ============================================================

-- 1. Basic Filter: Retrieve all Pre-Payroll tickets
SELECT ticket_id, region, resolution_hours
FROM hr_ops_tickets
WHERE category = 'Pre-Payroll';

-- 2. Multi-Condition Filter: High priority tickets taking > 10 hours
SELECT *
FROM hr_ops_tickets
WHERE priority = 'High'
  AND resolution_hours > 10;

-- 3. NULL Check: Identify unassigned tickets
SELECT ticket_id, region, status
FROM hr_ops_tickets
WHERE assigned_to IS NULL;

-- 4. Top-N Analysis: Top 2 Closed tickets with highest resolution hours
SELECT ticket_id, category, resolution_hours
FROM hr_ops_tickets
WHERE status = 'Closed'
ORDER BY resolution_hours DESC
LIMIT 2;
