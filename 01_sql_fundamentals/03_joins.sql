-- ============================================================
-- Day 3: INNER JOIN, LEFT JOIN & Multi-Table Aggregations
-- Tables: hr_ops_tickets, hr_analysts
-- ============================================================

-- 1. Basic INNER JOIN: Assigned tickets with analyst location
SELECT 
    t.ticket_id,
    t.category,
    t.assigned_to,
    a.team_location
FROM hr_ops_tickets t
INNER JOIN hr_analysts a
    ON t.assigned_to = a.analyst_name;

-- 2. LEFT JOIN: All tickets including unassigned ones
SELECT 
    t.ticket_id,
    t.region,
    t.assigned_to,
    a.team_location
FROM hr_ops_tickets t
LEFT JOIN hr_analysts a
    ON t.assigned_to = a.analyst_name;

-- 3. LEFT JOIN + IS NULL: Analysts with 0 assigned tickets
SELECT 
    a.analyst_name,
    a.team_location
FROM hr_analysts a
LEFT JOIN hr_ops_tickets t
    ON a.analyst_name = t.assigned_to
WHERE t.ticket_id IS NULL;

-- 4. JOIN + GROUP BY: Ticket count and avg resolution hours by team location
SELECT 
    a.team_location,
    COUNT(t.ticket_id) AS ticket_count,
    AVG(t.resolution_hours) AS avg_hours
FROM hr_ops_tickets t
INNER JOIN hr_analysts a
    ON t.assigned_to = a.analyst_name
GROUP BY a.team_location;
