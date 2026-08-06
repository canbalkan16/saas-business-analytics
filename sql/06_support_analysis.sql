-- ============================================
-- Support Analysis 1
-- Tickets by Priority
-- ============================================

SELECT
    priority,
    COUNT(*) AS tickets
FROM support_tickets
GROUP BY priority
ORDER BY tickets DESC;


SELECT
    ROUND(AVG(resolution_hours), 2) AS avg_resolution_hours
FROM support_tickets
WHERE ticket_status = 'Resolved';


SELECT *
FROM support_tickets
LIMIT 5;

SELECT
    sla_met,
    COUNT(*) AS tickets,
    SUM(COUNT(*)) OVER () as total,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),2) AS percentage
FROM support_tickets
GROUP BY sla_met;

SELECT
    ROUND(AVG(satisfaction_score),2) AS avg_satisfaction
FROM support_tickets
WHERE satisfaction_score IS NOT NULL;


SELECT
    priority,
    ROUND(AVG(resolution_hours),2) AS avg_resolution_hours
FROM support_tickets
WHERE ticket_status = 'Resolved'
GROUP BY priority
ORDER BY avg_resolution_hours;

SELECT
    ticket_category,
    COUNT(*) AS tickets
FROM support_tickets
GROUP BY ticket_category
ORDER BY tickets DESC;


SELECT
    reopened,
    COUNT(*) AS tickets,
    ROUND(
            100.0 * COUNT(*) /
            SUM(COUNT(*)) OVER (),
            2
    ) AS percentage
FROM support_tickets
GROUP BY reopened;


SELECT
    priority,
    ROUND(AVG(first_response_hours),2) AS avg_first_response_hours
FROM support_tickets
GROUP BY priority
ORDER BY avg_first_response_hours;