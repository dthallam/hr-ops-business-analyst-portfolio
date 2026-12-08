-- ============================================================
-- Day 2: Aggregations, GROUP BY & HAVING
-- Table: hr_ops_tickets
-- ============================================================

-- 1. Basic GROUP BY: Ticket count and average resolution hours per region
SELECT 
    region, 
    COUNT(*) AS ticket_count, 
    AVG(resolution_hours) AS avg_hours
FROM hr_ops_tickets
GROUP BY region
ORDER BY avg_hours ASC;

-- 2. WHERE + GROUP BY: Total resolution hours per category for Closed tickets only
SELECT 
    category, 
    SUM(resolution_hours) AS total_hours
FROM hr_ops_tickets
WHERE status = 'Closed'
GROUP BY category
ORDER BY total_hours DESC;

-- 3. IS NOT NULL + HAVING: Analysts assigned more than 1 ticket (excluding unassigned)
SELECT 
    assigned_to, 
    COUNT(*) AS ticket_count
FROM hr_ops_tickets
WHERE assigned_to IS NOT NULL
GROUP BY assigned_to
HAVING COUNT(*) > 1;

-- 4. BA Interview Combo: Priority levels with average resolution > 15 hours
SELECT 
    priority, 
    COUNT(*) AS ticket_count, 
    MAX(resolution_hours) AS max_hours
FROM hr_ops_tickets
GROUP BY priority
HAVING AVG(resolution_hours) > 15;
